module decoder(input logic [7:0] data,input logic [3:0] P,output logic [7:0] Cdata); 
    logic [3:0] S;
    logic [7:0] temp;
    //syndrome caclculation
    assign S[0] = P[0]^data[0]^data[1]^data[3]^data[4]^data[6];
    assign S[1] = P[1]^data[0]^data[2]^data[3]^data[5]^data[6];
    assign S[2] = P[2]^data[1]^data[2]^data[3]^data[7];
    assign S[3] = P[3]^data[4]^data[5]^data[6]^data[7];
    always_comb begin
        temp = 8'b0;
        //finding the error bit
        case(S)
            4'b0011: temp[0] = 1;
            4'b0101: temp[1] = 1;
            4'b0110: temp [2] = 1;
            4'b0111: temp[3] = 1;
            4'b1001: temp[4] = 1;
            4'b1010: temp[5] = 1;
            4'b1011: temp[6] = 1;
            4'b1100:  temp[7] = 1;
        endcase
        //correcting data
        Cdata = data^temp;
    end
endmodule