module top(
    input[0:7] sw,
    output[0:5] led
 );
 
light stairs(
    .downstairs(sw[0]),
    .upstairs(sw[1]),
    .stair_light(led[0])
);

adder firstAdder(
    .A(sw[2]),
    .B(sw[3]),
    .Y(led[1]),
    .carry(led[2])
);

full_adder LSB(
    .A(sw[4]),
    .B(sw[6]),
    .Cin(0),
    .Y(led[3])
);

full_adder MSB(
    .A(sw[5]),
    .B(sw[7]),
    .Cin(LSB.Cout),
    .Y(led[4]),
    .Cout(led[5])
);

endmodule