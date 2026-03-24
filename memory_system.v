module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output [7:0] memory
);

wire [7:0] arr_demux[3:0];
wire [7:0] muxInputs[3:0];
wire storeOutputs [3:0];


demultiplexer part1(
    .data(data),
    .sel(addr),
    .A(arr_demux[0]),
    .B(arr_demux[1]),
    .C(arr_demux[2]),
    .D(arr_demux[3])
);

demux enable(
    .In(store),
    .Sel(addr),
    .Y0(storeOutputs[0]),
    .Y1(storeOutputs[1]),
    .Y2(storeOutputs[2]),
    .Y3(storeOutputs[3])
);

genvar i; 
generate 
    for (i = 0; i < 4; i = i + 1) begin 
    byte_memory p1 (
        .data(arr_demux[i]),
        .store(storeOutputs[i]),
        .memory(muxInputs[i])
    );
    end
endgenerate


multiplexer part3(
    .Sel(addr),
    .A(muxInputs[0]),
    .B(muxInputs[1]),
    .C(muxInputs[2]),
    .D(muxInputs[3]),
    .Y(memory)
);



    // This should instantiate 4 instances of
    // byte_memory, and then demultiplex
    // data and store into the one selected by
    // addr

    // It should then multiplex the output of the
    // memory specified by addr into the memory
    // output for display on the LEDs

    // you will need 2 demultiplexers:
    // 1. Demultiplex data -> selected byte
    // 2. Demultiplex store -> selected byte

    // and one multiplexer:
    // 1. Multiplex selected byte -> memory

endmodule