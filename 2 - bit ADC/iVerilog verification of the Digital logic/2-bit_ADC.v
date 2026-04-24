`timescale 1ns/1ps
module adc_2bit (
    input OUT1, input OUT2, input OUT3,
    output wire L1, output wire L2, output wire L3, output wire L4 );

    wire not_OUT1, not_OUT2, not_OUT3;

    not (not_OUT1, OUT1);
    not (not_OUT2, OUT2);
    not (not_OUT3, OUT3);

    assign L1 = OUT1;
    and (L2, not_OUT1, OUT2);
    and (L3, not_OUT1, not_OUT2, OUT3);
    and (L4, not_OUT1, not_OUT2, not_OUT3);

endmodule  