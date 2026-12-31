`timescale 1ns/1ps

module picorv32_processor_tb;

    reg clk;
    reg reset;

    wire [31:0] result;
    wire done;

    picorv32_processor uut (
        .clk(clk),
        .reset(reset),
        .result(result),
        .done(done)
    );

    always #5 clk = ~clk;

    initial
    begin
        $dumpfile("picorv32_waveform.vcd");
        $dumpvars(0, picorv32_processor_tb);

        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #200;

        $display("Simulation completed");
        $display("Final Result = %d", result);
        $display("Done = %b", done);

        $finish;
    end

    initial
    begin
        $monitor("Time=%0t Reset=%b Result=%d Done=%b",
                  $time, reset, result, done);
    end

endmodule