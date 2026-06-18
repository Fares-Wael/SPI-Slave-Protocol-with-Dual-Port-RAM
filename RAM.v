module RAM #(
    parameter ADDR_SIZE = 8,
    parameter MEM_DEPTH = 256
)(
    input clk, rst_n,
    input rx_valid,
    input [ADDR_SIZE + 1 : 0] din,
    output reg tx_valid,
    output reg [ADDR_SIZE - 1 : 0] dout
);
    reg [ADDR_SIZE - 1 : 0] mem [MEM_DEPTH - 1 : 0];
    reg [ADDR_SIZE - 1 : 0] w_addr, r_addr;

    always @(posedge clk) begin
     if (!rst_n) begin
        dout <= 8'b0;
        tx_valid <= 1'b0;
        w_addr <= 8'b0;
        r_addr <= 8'b0;
    end
        else if (rx_valid) begin
            case (din[ADDR_SIZE + 1 : ADDR_SIZE])
                2'b00: begin
                    w_addr <= din[ADDR_SIZE - 1 : 0]; 
                    tx_valid <= 0;
                end
                2'b01: begin
                    mem[w_addr] <= din[ADDR_SIZE - 1 : 0]; 
                    tx_valid <= 0;
                end
                2'b10: begin
                    r_addr <= din[ADDR_SIZE - 1 : 0]; 
                    tx_valid <= 0;
                end
                2'b11: begin
                    dout <= mem[r_addr];
                    tx_valid <= 1;
                end
            endcase
        end
    end
endmodule
