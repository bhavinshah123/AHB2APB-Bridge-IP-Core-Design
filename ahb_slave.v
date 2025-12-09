module ahb_slave(  Hclk,
                   Hresetn, 
                   Hwrite,
                   Hreadyin,
                   Htrans,
                   Haddr,
                   Hwdata,
                   Hwdata_1,
                   Hwdata_2,
                   Valid,
                   Haddr_1,
                   Haddr_2,
                   Temp_selx,
                   Hwrite_reg
                   );



// ----------------------------input ports-----------------------------------------
input              Hwrite,Hreadyin,Hresetn,Hclk;
input      [31:0]  Haddr,Hwdata;
input      [1:0]   Htrans;

// ----------------------------output ports----------------------------------------
output reg [31:0]  Haddr_1,Haddr_2,Hwdata_1,Hwdata_2;
output reg [2:0]   Temp_selx;
output reg         Valid,Hwrite_reg;


// ----------------if reset is high,these all signals would be off-----------------
always@(posedge Hclk or negedge Hresetn)
    begin
        if(~Hresetn)
            begin
                Hwrite_reg <=  0;
                Haddr_1    <=  0;
                Haddr_2    <=  0;
                Hwdata_1   <=  0;
                Hwdata_2   <=  0;
            end
        else 
            begin
                Haddr_1    <= Haddr;
                Haddr_2    <= Haddr_1;
                Hwdata_1   <= Hwdata;
                Hwdata_2   <= Hwdata_1;
                Hwrite_reg <= Hwrite;
            end    
    end


//----------------for valid statement----------------------------------------------
always @(*)
    begin 
        if( (Htrans == 2'b10 || Htrans == 2'b11) && (Haddr <= 32'h8cff_ffff && Haddr >= 32'h8000_0000 ) && Hreadyin == 1'b1)
            begin
                Valid <= 1'b1;
            end
        else 
            begin
                Valid <= 1'b0;
            end    
    end    

//---------------for Htrans and one hot encoding--------------------------------------
always @(*)
    begin
                Temp_selx = 3'b000;
                if(Haddr < 32'h8400_0000 && Haddr > 32'h8000_0000)
                    begin
                        Temp_selx <= 3'b001;
                    end    
                if(Haddr < 32'h8800_0000 && Haddr > 32'h8400_0000)
                    begin
                        Temp_selx <= 3'b010;
                    end    
                if(Haddr < 32'h8c00_0000 && Haddr > 32'h8800_0000) 
                    begin
                        Temp_selx <= 3'b100;
                    end    
    end


endmodule