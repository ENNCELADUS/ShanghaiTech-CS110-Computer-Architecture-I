package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class Alu() extends Component {
  val io = new Bundle {
    // Alu input 1
    val srca = in(Bits(dataWidth bits))
    // Alu input 2
    val srcb = in(Bits(dataWidth bits))
    // Alu operation
    val aluOp = in(AluOp())
    // Alu output
    val result = out(Bits(dataWidth bits))
    // Alu less (-> BranchUnit)
    val less = out(Bool())
    // Alu zero (-> BranchUnit)
    val zero = out(Bool())
  }

  val shamt = io.srcb(0 until 5).asUInt

  io.result := B(0, dataWidth bits)
  switch(io.aluOp) {
    is(AluOp.add) { io.result := (io.srca.asUInt + io.srcb.asUInt).asBits }
    is(AluOp.sub) { io.result := (io.srca.asUInt - io.srcb.asUInt).asBits }
    is(AluOp.sll) { io.result := (io.srca.asUInt |<< shamt).asBits }
    is(AluOp.srl) { io.result := (io.srca.asUInt |>> shamt).asBits }
    is(AluOp.sra) { io.result := (io.srca.asSInt >> shamt).asBits }
    is(AluOp.xor) { io.result := io.srca ^ io.srcb }
    is(AluOp.or) { io.result := io.srca | io.srcb }
    is(AluOp.and) { io.result := io.srca & io.srcb }
    is(AluOp.slt) { io.result(0) := io.srca.asSInt < io.srcb.asSInt }
    is(AluOp.sltu) { io.result(0) := io.srca.asUInt < io.srcb.asUInt }
    is(AluOp.srca) { io.result := io.srca }
    is(AluOp.srcb) { io.result := io.srcb }
  }

  io.less := io.srca.asSInt < io.srcb.asSInt
  when(io.aluOp === AluOp.sltu) {
    io.less := io.srca.asUInt < io.srcb.asUInt
  }
  io.zero := io.result === 0
}

object AluSim extends App {
  Config.sim.compile(Alu()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object AluVerilog extends App {
  Config.spinal.generateVerilog(Alu())
}

object AluVhdl extends App {
  Config.spinal.generateVhdl(Alu())
}
