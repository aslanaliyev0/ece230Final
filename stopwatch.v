
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);

    wire [5:0] counter_Y_out;
    wire [4:0] Cout;
    wire resetwire;
    wire restart;

    full_adder fa_bit0 (
        .A(state[0]), .B(en), .Cin(1'b0),
        .Cout(Cout[0]), .Y(counter_Y_out[0])
    );
    d_flipflop dff_bit0 (
        .D(counter_Y_out[0]), .Clock(clk),
        .Reset(resetwire), .Q(state[0])
    );

    full_adder fa_bit1 (
        .A(state[1]), .B(1'b0), .Cin(Cout[0]),
        .Cout(Cout[1]), .Y(counter_Y_out[1])
    );
    d_flipflop dff_bit1 (
        .D(counter_Y_out[1]), .Clock(clk),
        .Reset(resetwire), .Q(state[1])
    );

    full_adder fa_bit2 (
        .A(state[2]), .B(1'b0), .Cin(Cout[1]),
        .Cout(Cout[2]), .Y(counter_Y_out[2])
    );
    d_flipflop dff_bit2 (
        .D(counter_Y_out[2]), .Clock(clk),
        .Reset(resetwire), .Q(state[2])
    );

    full_adder fa_bit3 (
        .A(state[3]), .B(1'b0), .Cin(Cout[2]),
        .Cout(Cout[3]), .Y(counter_Y_out[3])
    );
    d_flipflop dff_bit3 (
        .D(counter_Y_out[3]), .Clock(clk),
        .Reset(resetwire), .Q(state[3])
    );

    full_adder fa_bit4 (
        .A(state[4]), .B(1'b0), .Cin(Cout[3]),
        .Cout(Cout[4]), .Y(counter_Y_out[4])
    );
    d_flipflop dff_bit4 (
        .D(counter_Y_out[4]), .Clock(clk),
        .Reset(resetwire), .Q(state[4])
    );

    full_adder fa_bit5 (
        .A(state[5]), .B(1'b0), .Cin(Cout[4]),
        .Cout(), .Y(counter_Y_out[5])
    );
    d_flipflop dff_bit5 (
        .D(counter_Y_out[5]), .Clock(clk),
        .Reset(resetwire), .Q(state[5])
    );

    assign restart   = state[5] & state[4] & state[3] & state[2] & ~state[1] & ~state[0];
    assign resetwire = rst | restart;

endmodule

// full adder from lab 11
module full_adder(

    input A, B, Cin,

    output Y, Cout
);


    assign Y = A^B^Cin;
    assign Cout = (A&B)|(A&Cin)|(B&Cin);
    
endmodule

// d flip flop from lab 11
module d_flipflop(
    input D, Clock, Reset,
    output reg Q, 
    output notQ
    );
    
    initial begin
        Q <= 1'b0;
    end
    
    always @(posedge Clock, posedge Reset) begin
        if (Reset)
            Q <= 1'b0;
        else
            Q <= D;
    end
        
    assign notQ = ~Q;
    
    
endmodule
