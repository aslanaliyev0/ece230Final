//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    reg [5:0] next_state;
    reg [5:0] d_in;

    always @(*) begin
        if (state == 6'd0)
            next_state = 6'd0;  //when 0
        else
            next_state = state - 6'd1; //counting down
    end



    
    always @(*) begin
        if (load)
            d_in = load_value;     
        else if (en)
            d_in = next_state;  
        else
            d_in = state;         
    end
    



    // One dff per bit
    dff dff0 (.d(d_in[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff dff1 (.d(d_in[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff dff2 (.d(d_in[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff dff3 (.d(d_in[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff dff4 (.d(d_in[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff dff5 (.d(d_in[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule
