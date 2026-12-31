module picorv32_processor(
    input clk,
    input reset,
    output reg [31:0] result,
    output reg done
);

    parameter DATA_WIDTH = 32;
    parameter NUM_REGS = 4;

    reg [DATA_WIDTH-1:0] registers [0:NUM_REGS-1];
    reg [31:0] instruction;

    reg [1:0] state;
    reg [2:0] program_counter;

    parameter FETCH = 2'b00;
    parameter DECODE = 2'b01;
    parameter EXECUTE = 2'b10;

    always @(posedge clk or posedge reset)
    begin
        if (reset)
        begin
            state <= FETCH;
            program_counter <= 0;
            result <= 0;
            done <= 0;

            registers[0] <= 0;
            registers[1] <= 10;
            registers[2] <= 20;
            registers[3] <= 0;
        end
        else
        begin
            case(state)

                FETCH:
                begin
                    instruction <= program_counter;
                    state <= DECODE;
                end

                DECODE:
                begin
                    state <= EXECUTE;
                end

                EXECUTE:
                begin
                    case(program_counter)

                        0: result <= registers[1] + registers[2];

                        1: result <= registers[1] - registers[2];

                        2: result <= registers[1] & registers[2];

                        3: result <= registers[1] | registers[2];

                        default: result <= 0;

                    endcase

                    if (program_counter == 3)
                        done <= 1;
                    else
                        program_counter <= program_counter + 1;

                    state <= FETCH;
                end

            endcase
        end
    end

endmodule