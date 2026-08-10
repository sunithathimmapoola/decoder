`timescale 1ns/1ps

module decoder_2to4_tb;

    reg [1:0] A;
    reg       Enable;

    wire [3:0] Y;

    // Instantiate 2-to-4 Decoder
    decoder_2to4 uut (
        .A(A),
        .Enable(Enable),
        .Y(Y)
    );

    initial begin

        // Generate waveform
        $dumpfile("decoder_2to4.vcd");
        $dumpvars(0, decoder_2to4_tb);

        // Display output
        $monitor("Time = %0t ns | Enable = %b | A = %b | Y = %b",
                 $time, Enable, A, Y);

        // Disable decoder
        Enable = 1'b0;
        A = 2'b00;
        #10;

        // Enable = 1, A = 00
        Enable = 1'b1;
        A = 2'b00;
        #10;

        // A = 01
        A = 2'b01;
        #10;

        // A = 10
        A = 2'b10;
        #10;

        // A = 11
        A = 2'b11;
        #10;

        // Disable decoder
        Enable = 1'b0;
        A = 2'b00;
        #10;

        $finish;

    end

endmodule