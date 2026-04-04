A One bit guard mechanism, implemented on Heming code principles with Systemverilog.
The mechanism is made of an encoder which calculate parity bits, based on even 1 bits using bitwise XOR,
keeps them and in the transfer to the decoder. if noise interupts one of the bit,the decoder can use the parity bits
to calculate safety bits again in the the same method and the result will give the index of the fault data bit and correct it.
