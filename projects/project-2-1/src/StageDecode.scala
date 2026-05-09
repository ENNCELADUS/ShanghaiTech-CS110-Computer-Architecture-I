package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class StageDecode() extends Component {
  val io = new Bundle {
    // Instruction
    val instr = in(Bits(dataWidth bits))
    // Data of rs1 (output)
    val rs1Data = out(Bits(dataWidth bits))
    // Data of rs2 (output)
    val rs2Data = out(Bits(dataWidth bits))
    // Data of rd (input)
    val rdData = in(Bits(dataWidth bits))
    // Extended imm (output)
    val immExt = out(Bits(dataWidth bits))
    // Writeback select
    val resultSrc = out(ResultSrc())
    // Memory write enable
    val memWrite = out(Bool())
    // Memory operation
    val memOp = out(MemOp())
    // BranchUnit operation
    val branchOp = out(BranchOp())
    // Alu operation
    val aluOp = out(AluOp())
    // Int srca source select
    val intSrcA = out(IntSrcA())
    // Int srcb source select
    val intSrcB = out(IntSrcB())
    // Pc adder srcb source select
    val pcAddSrcA = out(PcAddSrcA())
  }

  // ControlUnit
  val cu = ControlUnit().setName("cu_u")
  // RegisterFile
  val rf = RegisterFile().setName("rf_u")
  // ImmExtend
  val ext = ImmExtend().setName("ext_u")

  val opcode = io.instr(6 downto 0)
  val rd = io.instr(11 downto 7)
  val funct3 = io.instr(14 downto 12)
  val rs1 = io.instr(19 downto 15)
  val rs2 = io.instr(24 downto 20)
  val funct7 = io.instr(31 downto 25)

  cu.io.opcode := opcode
  cu.io.funct3 := funct3
  cu.io.funct7 := funct7

  rf.io.rs1 := rs1
  rf.io.rs2 := rs2
  rf.io.rd := rd
  rf.io.rdData := io.rdData
  rf.io.regWrite := cu.io.regWrite

  ext.io.instr := io.instr
  ext.io.immSrc := cu.io.immSrc

  io.rs1Data := rf.io.rs1Data
  io.rs2Data := rf.io.rs2Data
  io.immExt := ext.io.immExt
  io.resultSrc := cu.io.resultSrc
  io.memWrite := cu.io.memWrite
  io.memOp := cu.io.memOp
  io.branchOp := cu.io.branchOp
  io.aluOp := cu.io.aluOp
  io.intSrcA := cu.io.intSrcA
  io.intSrcB := cu.io.intSrcB
  io.pcAddSrcA := cu.io.pcAddSrcA
}

object StageDecodeSim extends App {
  Config.sim.compile(StageDecode()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object StageDecodeVerilog extends App {
  Config.spinal.generateVerilog(StageDecode())
}

object StageDecodeVhdl extends App {
  Config.spinal.generateVhdl(StageDecode())
}
