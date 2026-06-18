module top (
    MOSI,
    MISO,
    SS_n,
    clk,
    rst_n
);
  parameter IDLE = 3'b000, CHK_CMD = 3'b001, WRITE = 3'b010, READ_ADD = 3'b011, READ_DATA = 3'b100;
  parameter MEM_DEPTH = 256, ADDR_SIZE = 8;
  input clk, rst_n, SS_n, MOSI;
  output MISO;
  wire rx_valid, tx_valid;
  wire [9:0] rx_data;
  wire [7:0] tx_data;
  SPI #(
      .IDLE(IDLE),
      .CHK_CMD(CHK_CMD),
      .WRITE(WRITE),
      .READ_ADD(READ_ADD),
      .READ_DATA(READ_DATA)
  ) spi_top (
      .MOSI(MOSI),
      .MISO(MISO),
      .SS_n(SS_n),
      .rx_valid(rx_valid),
      .tx_valid(tx_valid),
      .rx_data(rx_data),
      .tx_data(tx_data),
      .clk(clk),
      .rst_n(rst_n)
  );

  RAM #(
      .MEM_DEPTH(MEM_DEPTH),
      .ADDR_SIZE(ADDR_SIZE)
  ) ram_top (
      .din(rx_data),
      .rx_valid(rx_valid),
      .tx_valid(tx_valid),
      .dout(tx_data),
      .rst_n(rst_n),
      .clk(clk)
  );
endmodule
