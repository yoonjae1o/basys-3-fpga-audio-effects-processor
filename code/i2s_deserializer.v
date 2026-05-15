module i2s_deserializer (
    input wire bclk,
    input wire lrck,
    input wire sd_in,
    input wire rst,
    output reg [23:0] guitar_sample,
    output reg data_valid
);

reg [5:0] bit_cnt;
reg lrck_d1;
reg[23:0] shift_reg;
 


always @(posedge bclk) begin
  lrck_d1 <= lrck;
end

wire lrck_falling = (lrck_d1 == 1'b1 && lrck == 1'b0); //lrck negedge flag

//initiate bit count on lrck falling
always @(posedge bclk or negedge rst) begin 
    if (!rst) begin
        bit_cnt <= 6'd0;
    end else if (lrck_falling) begin
        bit_cnt <= 6'd0;
    end else begin
        bit_cnt <= bit_cnt + 1;
    end
end 

//shift and latch block 
always @(posedge bclk or negedge rst) begin
	if(bit_cnt >= 6'd1 && bit_cnt <= 6'd24) begin 
		shift_reg <= {shift_reg[22:0], sd_in};                     
	end
    
	//parallel latch window (bit count 24)
	if(bit_cnt == 6'd24) begin 
		guitar_sample <= shift_reg;
		data_valid <= 1'b1;
	end else begin 
		data_valid <= 1'b0; 
	end
end 
                            
endmodule          
                            
    

                          
                            
                          
  
