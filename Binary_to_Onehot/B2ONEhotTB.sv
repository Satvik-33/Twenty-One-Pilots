`timescale 1ns / 1ps

module tb_Binary_to_Onehot;

  // ===== Parameters =====
  parameter BIN_W     = 4;
  parameter ONE_HOT_W = (1 << BIN_W);

  // ===== DUT I/O =====
  reg  [BIN_W-1:0]     bin_i;
  wire [ONE_HOT_W-1:0] one_hot_o;

  // ===== Instantiate DUT =====
  Binary_to_Onehot #(
    .BIN_W(BIN_W),
    .ONE_HOT_W(ONE_HOT_W)
  ) dut (
    .bin_i(bin_i),
    .one_hot_o(one_hot_o)
  );

  // ===== Test Process =====
  initial begin
    $display("Time | Binary Input | One-Hot Output");
    $display("-----+--------------+----------------");

    // Loop through all possible binary inputs
    for (int i = 0; i < ONE_HOT_W; i++) begin
      bin_i = i;
      #5;  // wait 5 ns for propagation
      $display("%4t | %b | %b", $time, bin_i, one_hot_o);
    end

    $display("\nTest completed successfully!");
    $finish;
  end

endmodule
