package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class ControlUnit() extends Component {
  val io = new Bundle {
    // opcode
    val opcode = in(Bits(opcodeWidth bits))
    // funct3
    val funct3 = in(Bits(funct3Width bits))
    // funct7
    val funct7 = in(Bits(funct7Width bits))
    // resultSrc (-> Stage W, ResultIntMux)
    val resultSrc = out(ResultSrc())
    // regWrite  (-> Stage D, RegfileInt)
    val regWrite = out(Bool())
    // memWrite  (-> Stage M, Dmem)
    val memWrite = out(Bool())
    // memOp     (-> Stage M, Dmem)
    val memOp = out(MemOp())
    // branchOp  (-> Stage E, BranchUnit)
    val branchOp = out(BranchOp())
    // aluOp     (-> Stage E, Alu)
    val aluOp = out(AluOp())
    // intSrcA   (-> Stage E, IntSrcAMux)
    val intSrcA = out(IntSrcA())
    // intSrcB   (-> Stage E, IntSrcBMux)
    val intSrcB = out(IntSrcB())
    // pcAddSrcA (-> Stage E, PcAddSrcAMux)
    val pcAddSrcA = out(PcAddSrcA())
    // immSrc    (-> Stage D, ImmExtend)
    val immSrc = out(ImmSrc())
  }

  io.resultSrc := ResultSrc.alu
  io.regWrite := False
  io.memWrite := False
  io.memOp := MemOp.word
  io.branchOp := BranchOp.pc4
  io.aluOp := AluOp.add
  io.intSrcA := IntSrcA.rs1
  io.intSrcB := IntSrcB.rs2
  io.pcAddSrcA := PcAddSrcA.pc
  io.immSrc := ImmSrc.i1

  switch(io.opcode) {
    is(OpCode.op) {
      io.regWrite := True
      io.resultSrc := ResultSrc.alu
      io.intSrcA := IntSrcA.rs1
      io.intSrcB := IntSrcB.rs2
      switch(io.funct3) {
        is(F3Alu.add) {
          io.aluOp := AluOp.add
          when(io.funct7 === F7.alun) {
            io.aluOp := AluOp.sub
          }
        }
        is(F3Alu.sll) { io.aluOp := AluOp.sll }
        is(F3Alu.srl) {
          io.aluOp := AluOp.srl
          when(io.funct7 === F7.alun) {
            io.aluOp := AluOp.sra
          }
        }
        is(F3Alu.xor) { io.aluOp := AluOp.xor }
        is(F3Alu.or) { io.aluOp := AluOp.or }
        is(F3Alu.and) { io.aluOp := AluOp.and }
        is(F3Alu.slt) { io.aluOp := AluOp.slt }
        is(F3Alu.sltu) { io.aluOp := AluOp.sltu }
      }
    }
    is(OpCode.opimm) {
      io.regWrite := True
      io.resultSrc := ResultSrc.alu
      io.intSrcA := IntSrcA.rs1
      io.intSrcB := IntSrcB.imm
      io.immSrc := ImmSrc.i1
      switch(io.funct3) {
        is(F3Alu.add) { io.aluOp := AluOp.add }
        is(F3Alu.sll) {
          io.aluOp := AluOp.sll
          io.immSrc := ImmSrc.i2
        }
        is(F3Alu.srl) {
          io.immSrc := ImmSrc.i2
          io.aluOp := AluOp.srl
          when(io.funct7 === F7.alun) {
            io.aluOp := AluOp.sra
          }
        }
        is(F3Alu.xor) { io.aluOp := AluOp.xor }
        is(F3Alu.or) { io.aluOp := AluOp.or }
        is(F3Alu.and) { io.aluOp := AluOp.and }
        is(F3Alu.slt) { io.aluOp := AluOp.slt }
        is(F3Alu.sltu) { io.aluOp := AluOp.sltu }
      }
    }
    is(OpCode.load) {
      io.regWrite := True
      io.resultSrc := ResultSrc.mem
      io.intSrcA := IntSrcA.rs1
      io.intSrcB := IntSrcB.imm
      io.immSrc := ImmSrc.i1
      io.aluOp := AluOp.add
      switch(io.funct3) {
        is(F3Mem.byte) { io.memOp := MemOp.byte }
        is(F3Mem.half) { io.memOp := MemOp.half }
        is(F3Mem.word) { io.memOp := MemOp.word }
        is(F3Mem.byteu) { io.memOp := MemOp.byteu }
        is(F3Mem.halfu) { io.memOp := MemOp.halfu }
      }
    }
    is(OpCode.store) {
      io.memWrite := True
      io.intSrcA := IntSrcA.rs1
      io.intSrcB := IntSrcB.imm
      io.immSrc := ImmSrc.s
      io.aluOp := AluOp.add
      switch(io.funct3) {
        is(F3Mem.byte) { io.memOp := MemOp.byte }
        is(F3Mem.half) { io.memOp := MemOp.half }
        is(F3Mem.word) { io.memOp := MemOp.word }
      }
    }
    is(OpCode.branch) {
      io.intSrcA := IntSrcA.rs1
      io.intSrcB := IntSrcB.rs2
      io.pcAddSrcA := PcAddSrcA.pc
      io.immSrc := ImmSrc.b
      io.aluOp := AluOp.sub
      switch(io.funct3) {
        is(F3Branch.beq) { io.branchOp := BranchOp.beq }
        is(F3Branch.bne) { io.branchOp := BranchOp.bne }
        is(F3Branch.blt) { io.branchOp := BranchOp.blt }
        is(F3Branch.bge) { io.branchOp := BranchOp.bge }
        is(F3Branch.bltu) {
          io.branchOp := BranchOp.blt
          io.aluOp := AluOp.sltu
        }
        is(F3Branch.bgeu) {
          io.branchOp := BranchOp.bge
          io.aluOp := AluOp.sltu
        }
      }
    }
    is(OpCode.jal) {
      io.regWrite := True
      io.resultSrc := ResultSrc.pc4
      io.branchOp := BranchOp.jump
      io.pcAddSrcA := PcAddSrcA.pc
      io.immSrc := ImmSrc.j
    }
    is(OpCode.jalr) {
      io.regWrite := True
      io.resultSrc := ResultSrc.pc4
      io.branchOp := BranchOp.jump
      io.pcAddSrcA := PcAddSrcA.rs1
      io.immSrc := ImmSrc.i1
    }
    is(OpCode.lui) {
      io.regWrite := True
      io.resultSrc := ResultSrc.alu
      io.intSrcB := IntSrcB.imm
      io.immSrc := ImmSrc.u
      io.aluOp := AluOp.srcb
    }
    is(OpCode.auipc) {
      io.regWrite := True
      io.resultSrc := ResultSrc.alu
      io.intSrcA := IntSrcA.pc
      io.intSrcB := IntSrcB.imm
      io.immSrc := ImmSrc.u
      io.aluOp := AluOp.add
    }
  }
}

object ControlUnitSim extends App {
  Config.sim.compile(ControlUnit()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object ControlUnitVerilog extends App {
  Config.spinal.generateVerilog(ControlUnit())
}

object ControlUnitVhdl extends App {
  Config.spinal.generateVhdl(ControlUnit())
}
