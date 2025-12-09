module Ahb_master ( Hclk,
                    Hresetn,
                    Hready_out,
                    Hresp,
                    Hrdata,
                    Hwrite,
                    Hreadyin,
                    Htrans,
                    Haddr,
                    Hwdata
                    );


//------------------------- output and input declarations------------------------
input             Hclk,Hresetn,Hready_out;
input      [1:0]  Hresp;
input      [31:0] Hrdata;
output reg        Hwrite,Hreadyin;
output reg [2:0]  Htrans;
output reg [31:0] Haddr,Hwdata; 


//----------------------task for single_write------------------------------------
  task single_write;
    begin
      @(negedge Hclk);
      begin
        Haddr    = 32'h8000_0001;
        Hwrite   = 1;
        Hreadyin = 1;
        Htrans   = 2'b10;
      end
      @(negedge Hclk);
      begin
        Hwdata   = 32'h1234_5678;
        Htrans   = 2'b00;
      end
    end
  endtask

//-----------------------task for single read-------------------------------------
  task single_read;
    begin
      @(negedge Hclk);
      begin
        Haddr    = 32'h8400_0002;
        Hwrite   = 0;
        Hreadyin = 1;
        Htrans   = 2'b10;
      end
      @(negedge Hclk);
      begin
        Htrans   = 2'd00;
      end
    end
  endtask




endmodule