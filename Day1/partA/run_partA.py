import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, Timer, ReadWrite

test = []
result = []

def file_to_list():
    with open('input.txt', 'r') as input_d:
        val = [int(line.strip()) for line in input_d]
    return val;

@cocotb.test
async def enter_vals(dut):
    paridy = False
    dut.rst.value = 0
    id_list = file_to_list()
    dut.id_in.value = id_list[0]

    clock = Clock(dut.clk, 10, unit = "ns")
    cocotb.start_soon(clock.start())

    await Timer(90, "ns")
    dut.rst.value = 1
    check = 2
    await Timer(10, "ns")
    i = 0
    cocotb.log.info("%i -- %i", i, len(id_list))
    while(i < len(id_list)):
        await RisingEdge(dut.clk)
        if(dut.po.value != check):
            cocotb.log.info("IN: %s  OUT: %s, %i", dut.id_in.value, dut.out_s.value, i)
            paridy = not paridy
            check = dut.po.value
            dut.id_in.value = id_list[i]
            i = i+1

        dut.pi.value = int(paridy)
    await RisingEdge(dut.clk)
    cocotb.log.info("IN: %s OUT: %s", dut.id_in.value, dut.out_s.value)
    await RisingEdge(dut.clk)
    cocotb.log.info("IN: %s OUT: %s", dut.id_in.value, dut.out_s.value)
