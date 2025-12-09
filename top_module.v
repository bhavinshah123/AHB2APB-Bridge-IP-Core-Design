module top_module( Haddr,
                   Hwdata,
                   Hwrite,
                   Hclk,
                   Hresetn,
                   Htrans,
                   Hreadyin,
                   Hresp,
                   Hrdata,
                   Prdata,
                   Paddr,
                   Pwrite,
                   Pwdata,
                   Penable,
                   Pselx,
                   Hready_out
                );

input              Hwrite,Hreadyin,Hresetn,Hclk;
input      [31:0]  Haddr,Hwdata;
input      [1:0]   Htrans;
input      [31:0]  Prdata;

output             Pwrite,Penable,Hready_out;
output     [2:0]   Pselx;
output     [31:0]  Paddr,Pwdata;
output     [1:0]   Hresp;
output     [31:0]  Hrdata;
 
wire Valid;
wire Hwrite_reg;
wire [2:0] Temp_selx;
wire [31:0] Haddr_1,Haddr_2,Hwdata_1,Hwdata_2;



//Instantiating AHB_SLAVE
ahb_slave AHB_SLAVE(Hclk,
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
                    Hwrite_reg);

//Instantiating FSM Controller
apb_fsmcontr APB_FSM(Hclk,
                     Hresetn,   
                     Valid,
                     Hready_out,
                     Haddr_1,
                     Haddr_2,
                     Hwdata_1,
                     Hwdata_2,
                     Hwrite_reg,
                     Hwrite,
                     Hresp,
                     Hrdata,
                     Temp_selx,
                     Prdata,
                     Pwrite,
                     Penable,
                     Pselx,
                     Paddr,
                     Pwdata);

                    
  
endmodule