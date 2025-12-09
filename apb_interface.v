module apb_interface(Pwrite,
                     Pwrite_out,
                     Penable,
                     Penable_out,
                     Pselx,
                     Pselx_out,
                     Paddr,
                     Paddr_out,
                     Pwdata,
                     Pwdata_out,
                     Prdata);

input        Pwrite,Penable; 
input [2:0]  Pselx;
input [31:0] Paddr;
input [31:0] Pwdata;

output         Pwrite_out,Penable_out;
output      [2:0]   Pselx_out;
output      [31:0]  Paddr_out,Pwdata_out;
output reg  [31:0]  Prdata;

assign Pwrite_out  = Pwrite;
assign Penable_out = Penable;
assign Pwdata_out  = Pwdata;
assign Paddr_out   = Paddr;
assign Pselx_out   = Pselx;

always @(*) 
    begin
        if (~Pwrite && Penable) 
            begin
                Prdata = 32'd1234;    
            end
        else
            begin
                Prdata = 0;    
            end        
    end

endmodule    
