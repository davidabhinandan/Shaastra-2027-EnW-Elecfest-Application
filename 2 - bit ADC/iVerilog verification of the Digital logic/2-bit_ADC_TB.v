`timescale 1ns/1ps

module adc_2bit_testbench;
    reg OUT1, OUT2, OUT3;
    wire L1, L2, L3, L4;

    adc_2bit dut(OUT1, OUT2, OUT3, L1, L2, L3, L4);

    initial begin
        $dumpfile ("2-bit_ADC_TB.vcd");
        $dumpvars (0, adc_2bit_testbench);
    end

    initial begin
        $display("testing the 2-bit ADC:");
        $monitor("OUT1 = %b, OUT2 = %b, OUT3 = %b, L1 = %b, L2 = %b, L3 = %b, L4 = %b", OUT1, OUT2, OUT3, L1, L2, L3, L4);
        OUT1 = 0; OUT2 = 0; OUT3 = 0; #10;
        OUT1 = 0; OUT2 = 0; OUT3 = 1; #10;
        OUT1 = 0; OUT2 = 1; OUT3 = 0; #10;
        OUT1 = 0; OUT2 = 1; OUT3 = 1; #10;
        OUT1 = 1; OUT2 = 0; OUT3 = 0; #10;
        OUT1 = 1; OUT2 = 0; OUT3 = 1; #10;
        OUT1 = 1; OUT2 = 1; OUT3 = 0; #10;
        OUT1 = 1; OUT2 = 1; OUT3 = 1; #10;

        $finish;

    end

endmodule