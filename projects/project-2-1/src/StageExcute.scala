package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class StageExcute() extends Component {
  val io = new Bundle {
    // Data of rs1
    val rs1Data = in(Bits(dataWidth bits))
    // Data of rs2
    val rs2Data = in(Bits(dataWidth bits))
    // Extended imm
    val immExt = in(Bits(dataWidth bits))
    // Alu calculation result
    val aluResult = out(Bits(dataWidth bits))
    // Pc (to calculate pctarget = pc + imm)
    val pc = in(Bits(addrWidth bits))
    // Pc target
    val pcTarget = out(Bits(addrWidth bits))
    // BranchUnit operation
    val branchOp = in(BranchOp())
    // Alu operation
    val aluOp = in(AluOp())
    // Int srca source select
    val intSrcA = in(IntSrcA())
    // Int srcb source select
    val intSrcB = in(IntSrcB())
    // Pc adder srcb source select
    val pcAddSrcA = in(PcAddSrcA())
    // Pc next select
    val pcSrc = out(PcSrc())
  }

  // Alu
  val alu = Alu().setName("alu_u")
  // BranchUnit
  val bu = BranchUnit().setName("bu_u")

  val aluSrcA = Bits(dataWidth bits)
  val aluSrcB = Bits(dataWidth bits)
  val pcAddBase = Bits(addrWidth bits)

  aluSrcA := io.rs1Data
  switch(io.intSrcA) {
    is(IntSrcA.rs1) { aluSrcA := io.rs1Data }
    is(IntSrcA.pc) { aluSrcA := io.pc }
  }

  aluSrcB := io.rs2Data
  switch(io.intSrcB) {
    is(IntSrcB.rs2) { aluSrcB := io.rs2Data }
    is(IntSrcB.imm) { aluSrcB := io.immExt }
  }

  pcAddBase := io.pc
  switch(io.pcAddSrcA) {
    is(PcAddSrcA.rs1) { pcAddBase := io.rs1Data }
    is(PcAddSrcA.pc) { pcAddBase := io.pc }
  }

  alu.io.srca := aluSrcA
  alu.io.srcb := aluSrcB
  alu.io.aluOp := io.aluOp

  bu.io.less := alu.io.less
  bu.io.zero := alu.io.zero
  bu.io.branchOp := io.branchOp

  io.aluResult := alu.io.result
  io.pcTarget := (pcAddBase.asUInt + io.immExt.asUInt).asBits
  io.pcSrc := bu.io.pcSrc
}

object StageExcuteSim extends App {
  Config.sim.compile(StageExcute()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object StageExcuteVerilog extends App {
  Config.spinal.generateVerilog(StageExcute())
}

object StageExcuteVhdl extends App {
  Config.spinal.generateVhdl(StageExcute())
}
