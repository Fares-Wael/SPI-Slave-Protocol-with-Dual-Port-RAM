module top_tb ();
  reg clk, rst_n, SS_n, MOSI;
  wire MISO;

  top top_1 (
      .MOSI (MOSI),
      .MISO (MISO),
      .SS_n (SS_n),
      .clk  (clk),
      .rst_n(rst_n)
  );

  initial begin
    clk = 0;
    forever begin
      #1 clk = ~clk;
    end
  end

  initial begin
    rst_n = 0;  //rst
    MOSI  = 0;
    SS_n  = 1;
    $readmemh("mem.dat", top_1.ram_top.mem);
    @(negedge clk);
    rst_n = 1;
    SS_n  = 1;
    repeat (2) @(negedge clk);

    MOSI = 0; //Write_address
    SS_n = 0;
    repeat (2) @(negedge clk);

    MOSI = 0;
    repeat (7) @(negedge clk);

    repeat (3) begin
      MOSI = 1;
      @(negedge clk);
    end

    SS_n = 1;
    repeat (2) @(negedge clk);

    MOSI = 0;  //write_data
    SS_n = 0;
    repeat (2) @(negedge clk);

    MOSI = 0;
    @(negedge clk);

    repeat (9) begin
      MOSI = ~MOSI;
      @(negedge clk);
    end

    SS_n = 1;
    repeat (2) @(negedge clk);

    MOSI = 1;  //read_address
    SS_n = 0;
    repeat (2) @(negedge clk);

    MOSI = 1;
    @(negedge clk);

    MOSI = 0;
    repeat (6) @(negedge clk);

    repeat (3) begin
      MOSI = 1;
      @(negedge clk);
    end

    SS_n = 1;
    repeat (2) @(negedge clk);

    MOSI = 1;
    SS_n = 0;
    repeat (2) @(negedge clk);

    repeat (19) begin
      MOSI = 1;
      @(negedge clk);
    end

    SS_n = 1;
    repeat (2) @(negedge clk);

    $stop;
  end
endmodule
