module SPI #(
    parameter IDLE = 3'b000,
    parameter CHK_CMD = 3'b001,
    parameter WRITE = 3'b010,
    parameter READ_ADD = 3'b011,
    parameter READ_DATA = 3'b100
) (
    input            MOSI,      // SPI Data Input
    input            SS_n,      // Slave Select
    input            clk,
    input            rst_n,
    input            tx_valid,  // Data Ready from RAM
    input      [7:0] tx_data,   // Data to send from RAM
    output reg       rx_valid,  // Data Received Flag
    output reg       MISO,      // SPI Data Output
    output reg [9:0] rx_data    // Received Data
);
  (* fsm_encoding = "gray" *)
  reg [2:0] cs, ns;
  reg [3:0] counter1, counter2;
  reg [9:0] shift_reg;  // Register for Receiving Data
  reg read_state;

  // State Memory (Sequential Logic)
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) cs <= IDLE;
    else cs <= ns;
  end

  // Next State Logic
  always @(*) begin
    case (cs)
      IDLE: begin
        if (SS_n == 0) ns = CHK_CMD;
        else ns = IDLE;
      end
      CHK_CMD: begin
        if (SS_n == 0) begin
          if (MOSI == 0) ns = WRITE;
          else if (MOSI == 1) begin
            if (read_state == 0) ns = READ_ADD;
            else ns = READ_DATA;
          end
        end else ns = IDLE;
      end
      WRITE: begin
        if (!SS_n) ns = WRITE;
        else ns = IDLE;
      end
      READ_ADD: begin
        if (!SS_n) ns = READ_ADD;
        else if (SS_n == 1) ns = IDLE;
      end
      READ_DATA: begin
        if (!SS_n) ns = READ_DATA;
        else if (SS_n == 1) ns = IDLE;
      end
      default: ns = IDLE;
    endcase
  end

  // Output Logic
  always @(posedge clk) begin
    if (!rst_n) begin
      MISO <= 0;
      rx_data <= 10'b0;
      counter1 <= 0;
      counter2 <= 8;
      rx_valid <= 0;
      shift_reg <= 0;
      read_state <= 0;
    end else begin
      case (cs)
        IDLE: begin
          MISO <= 0;
          counter1 <= 0;
          counter2 <= 8;
          rx_valid <= 0;
          shift_reg <= 0;
        end
        CHK_CMD: begin
          MISO <= 0;
          rx_valid <= 0;
          counter1 <= 0;
          counter2 <= 8;
          shift_reg <= 0;
        end
        WRITE: begin  // WRITE OPERATION
          if (counter1 < 10) begin
            shift_reg <= {shift_reg[8:0], MOSI};  // Shift in bits from MOSI
            counter1  <= counter1 + 1;
          end else begin
            rx_data <= shift_reg;
            if (counter1 == 10 && shift_reg[9] == 0) rx_valid <= 1;
            else if (counter1 == 10 && shift_reg[9] != 0) rx_valid <= 0;
          end
        end
        READ_ADD: begin  
          if (counter1 < 10) begin
            shift_reg <= {shift_reg[8:0], MOSI};  // Shift in bits from MOSI
            counter1  <= counter1 + 1;
          end else begin
            rx_data <= shift_reg;
            if (counter1 == 10 && shift_reg[9 : 8] == 2'b10) begin
              rx_valid <= 1;
              read_state = 1;
            end else if (counter1 == 10 && shift_reg[9 : 8] != 2'b10) rx_valid <= 0;
          end
        end
        READ_DATA: begin  // WRITE OPERATION
          if (counter1 < 10) begin
            shift_reg <= {shift_reg[8:0], MOSI};  // Shift in bits from MOSI
            counter1  <= counter1 + 1;
          end else begin
            rx_data <= shift_reg;
            if (counter1 == 10 && shift_reg[9 : 8] == 2'b11) begin
              rx_valid <= 1;
              read_state = 0;
            end else if (counter1 == 10 && shift_reg[9 : 8] != 2'b11) rx_valid <= 0;
          end
          if (tx_valid) begin
            if (counter2 > 0) begin
              MISO <= tx_data[counter2-1];
              counter2 <= counter2 - 1;
              rx_valid <= 0;
              read_state <= 0;
            end else begin
              MISO <= 0;
            end
          end
        end
        default: begin
          MISO <= 0;
          rx_data <= 0;
          rx_valid <= 0;
          counter1 <= 0;
          counter2 <= 8;
          read_state <= 0;
        end
      endcase
    end
  end

endmodule
