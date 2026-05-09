package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class ImmExtend() extends Component {
  val io = new Bundle {
    // instruction (including immedaite)
    val instr = in(Bits(dataWidth bits))
    // immediate type
    val immSrc = in(ImmSrc())
    // immediate extended
    val immExt = out(Bits(dataWidth bits))
  }

  val immI1 = io.instr(31 downto 20).asSInt.resize(dataWidth).asBits
  val immI2 = io.instr(24 downto 20).asUInt.resize(dataWidth).asBits
  val immS = (io.instr(31 downto 25) ## io.instr(11 downto 7)).asSInt.resize(dataWidth).asBits

  val immB = Bits(13 bits)
  immB(12) := io.instr(31)
  immB(11) := io.instr(7)
  immB(10 downto 5) := io.instr(30 downto 25)
  immB(4 downto 1) := io.instr(11 downto 8)
  immB(0) := False

  val immJ = Bits(21 bits)
  immJ(20) := io.instr(31)
  immJ(19 downto 12) := io.instr(19 downto 12)
  immJ(11) := io.instr(20)
  immJ(10 downto 1) := io.instr(30 downto 21)
  immJ(0) := False

  val immU = io.instr(31 downto 12) ## B(0, 12 bits)

  io.immExt := 0
  switch(io.immSrc) {
    is(ImmSrc.i1) { io.immExt := immI1 }
    is(ImmSrc.i2) { io.immExt := immI2 }
    is(ImmSrc.s) { io.immExt := immS }
    is(ImmSrc.b) { io.immExt := immB.asSInt.resize(dataWidth).asBits }
    is(ImmSrc.j) { io.immExt := immJ.asSInt.resize(dataWidth).asBits }
    is(ImmSrc.u) { io.immExt := immU }
  }
}

object ImmExtendSim extends App {
  Config.sim.compile(ImmExtend()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object ImmExtendVerilog extends App {
  Config.spinal.generateVerilog(ImmExtend())
}

object ImmExtendVhdl extends App {
  Config.spinal.generateVhdl(ImmExtend())
}
