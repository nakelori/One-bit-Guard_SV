module encoder(input logic [7:0] data, output logic [7:0] Data, output logic [3:0] P);
   assign Data = data; //connect databits

   //parity calculation
   assign P[0] = data[0]^data[1]^data[3]^data[4]^data[6];  
   assign P[1] = data[0]^data[2]^data[3]^data[5]^data[6];
   assign P[2] = data[1]^data[2]^data[3]^data[7];
   assign P[3] = data[4]^data[5]^data[6]^data[7];

endmodule