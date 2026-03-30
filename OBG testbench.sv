module OBG_tb;

//input
    logic [7:0] datain,corruptdata; 
//output
    logic [7:0] Correctdata;
//connectors
    logic [3:0] Pflow;

    encoder dut1 (.data(datain),.P(Pflow));
    decoder dut2 (.data(corruptdata),.P(Pflow),.Cdata(Correctdata));

    initial begin           
        $dumpfile("obg.vcd");
         $dumpvars(0, OBG_tb);
          datain = 8'b10101010; 
          corruptdata = 8'b10101011;
          #10;
          $finish; 
    end
endmodule
