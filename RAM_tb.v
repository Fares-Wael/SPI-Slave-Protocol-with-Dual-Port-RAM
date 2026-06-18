module RAM_tb ();
    parameter MEM_DEPTH = 256;
    parameter ADDR_SIZE = 8;

    reg clk, rst_n;
    reg rx_valid;
    reg [9:0] din;
    wire [7:0] dout;
    wire tx_valid;

    // Instantiate DUT (Device Under Test)
    RAM #(
        .MEM_DEPTH(MEM_DEPTH),
        .ADDR_SIZE(ADDR_SIZE)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .dout(dout),
        .tx_valid(tx_valid),
        .rx_valid(rx_valid)
    );

    // Clock generation (10ns period -> 100MHz)
    always #5 clk = ~clk;

    // Initial setup
    initial begin
        // Load memory from file
        $readmemh("mem.dat", dut.mem);

        // Initialize signals
        clk = 0;
        rst_n = 0;
        rx_valid = 0;
        din = 0;
        
        // Reset sequence
        #20;
        rst_n = 1;
        #10;

        // WRITE ADDRESS (Store address in w_addr)
        @(negedge clk);
        rx_valid = 1;
        din = {2'b00, 8'h05};  // Store data at address 0x05

        @(negedge clk);
        rx_valid = 1;
        din = {2'b01, 8'hAA};  // Write data 0xAA to address 0x05

        // WRITE ADDRESS (Store address in w_addr)
        @(negedge clk);
        rx_valid = 1;
        din = {2'b00, 8'h10};  // Store data at address 0x10

        @(negedge clk);
        rx_valid = 1;
        din = {2'b01, 8'h55};  // Write data 0x55 to address 0x10

        // READ ADDRESS (Set read address)
        @(negedge clk);
        rx_valid = 1;
        din = {2'b10, 8'h05};  // Read from address 0x05

        @(negedge clk);
        rx_valid = 1;
        din = {2'b11, 8'h00};  // Trigger read

        // READ ADDRESS (Set read address)
        @(negedge clk);
        rx_valid = 1;
        din = {2'b10, 8'h10};  // Read from address 0x10

        @(negedge clk);
        rx_valid = 1;
        din = {2'b11, 8'h00};  // Trigger read

        // Stop simulation
        #50;
        $stop;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | din=%b | dout=%h | tx_valid=%b", 
                 $time, din, dout, tx_valid);
    end
endmodule
