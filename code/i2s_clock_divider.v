module i2s_clock_divider (
  input wire mclk,
  input wire rst_n,
  output reg bclk, 
  output reg lrck
);
  
  reg [1:0] bclk_counter; // counts 0 to 1 to divide mclk by 4 
  reg [5:0] lrck_counter; // counts 0 to 31 to divide mclk by 64
  
  always @(posedge clk or posedge rst_n) begin
    if(rst_n) begin 
      bclk_counter <= 0;
      bclk <= 0; 
    end else begin
      if (bclk_counter = 1'd1) begin
        bclk_counter <= 0;
        bclk <= ~bclk;
      end else begin
        bclk_counter <= bclk_counter + 1; 
      end
    end 
  end
  
  always @(posedge clk or posedge rst_n) begin
    if (rst_n) begin
      lrck_counter <= 0;
      lrck <= 0;
    end else begin
      if (lrck_counter = 6'd31) begin
        lrck_counter <= 0;
        lrck <= ~lrck; 
      end else begin
        lrck <= lrck_counter + 1;
      end
    end
  end
  
endmodule

      
     
