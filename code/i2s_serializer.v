module i2s_serializer (
    input wire bclk,
    input wire lrck,
    input wire [5:0] bit_cnt
	input wire [23:0] sd_in,
    input wire rst,
	output reg sd_out 
);

reg lrck_d1;
reg [23:0] guitar_effect_out;
reg[23:0] outbound_reg;  

always @(posedge bclk) begin
  lrck_d1 <= lrck;
end

wire lrck_falling = (lrck_d1 == 1'b1 && lrck == 1'b0);

always @(posedge bclk or negedge rst) begin	
	if(!rst) begin
		outbound_reg <= 24'd0;
        sd_out       <= 1'b0;	
	end else begin
		if(bit_cnt == 6'd0) begin
			outbound_reg <= guitar_effect_out;
		end 
		
		else if ( bit_cnt >= 6'd1 && bit_cnt =< 6'd24) begin
			sd_out <= outbound_reg[23];
			outbound_reg <= {outbound_reg[22:0], 1'b0};
		end 
	
		else begin 
			sd_out <= 1'b0;
		end
	end
end
	
		
	
