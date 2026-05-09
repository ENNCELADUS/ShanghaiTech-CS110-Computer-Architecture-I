package Qin110

import spinal.core._
import spinal.core.sim._
import spinal.lib._
import Qin110.Constant._
import Qin110.{MainConfig => cfg}

case class StageMemory() extends Component {
  val io = new Bundle {
    // Alu result (input as addr)
    val aluResult = in(Bits(dataWidth bits))
    // Data of rs2 (input as write data)
    val rs2Data = in(Bits(dataWidth bits))
    // Mem result (output as read data)
    val memResult = out(Bits(dataWidth bits))
    // Mem write enable
    val memWrite = in(Bool())
    // Mem operation
    val memOp = in(MemOp())
    // Dmem interface
    val dmem = master(PortDmem())
  }

  io.dmem.addr := io.aluResult
  io.dmem.dataWr := io.rs2Data
  io.dmem.enableWr := io.memWrite
  io.dmem.select := True

  io.dmem.length := BusLength.word
  switch(io.memOp) {
    is(MemOp.byte) { io.dmem.length := BusLength.byte }
    is(MemOp.half) { io.dmem.length := BusLength.half }
    is(MemOp.word) { io.dmem.length := BusLength.word }
    is(MemOp.byteu) { io.dmem.length := BusLength.byte }
    is(MemOp.halfu) { io.dmem.length := BusLength.half }
  }

  io.memResult := io.dmem.dataRd
  switch(io.memOp) {
    is(MemOp.byte) { io.memResult := io.dmem.dataRd(7 downto 0).asSInt.resize(dataWidth).asBits }
    is(MemOp.half) { io.memResult := io.dmem.dataRd(15 downto 0).asSInt.resize(dataWidth).asBits }
    is(MemOp.word) { io.memResult := io.dmem.dataRd }
    is(MemOp.byteu) { io.memResult := io.dmem.dataRd(7 downto 0).asUInt.resize(dataWidth).asBits }
    is(MemOp.halfu) { io.memResult := io.dmem.dataRd(15 downto 0).asUInt.resize(dataWidth).asBits }
  }
}

object StageMemorySim extends App {
  Config.sim.compile(StageMemory()).doSim { dut =>
    dut.clockDomain.forkStimulus(period = 10, resetCycles = 9)
    dut.clockDomain.waitRisingEdge()

  }
}

object StageMemoryVerilog extends App {
  Config.spinal.generateVerilog(StageMemory())
}

object StageMemoryVhdl extends App {
  Config.spinal.generateVhdl(StageMemory())
}
