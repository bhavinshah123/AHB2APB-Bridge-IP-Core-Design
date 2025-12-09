module  Top_module_tb ();

reg         Hclk,Hresetn;
wire        Hready_out;
wire [1:0]  Hresp;
wire [31:0] Hrdata;
wire        Hwrite,Hreadyin;
wire [2:0]  Htrans;
wire [31:0] Haddr,Hwdata;

wire        Pwrite,Penable; 
wire [2:0]  Pselx;
wire [31:0] Paddr;
wire [31:0] Pwdata;

wire        Pwrite_out,Penable_out;
wire [2:0]  Pselx_out;
wire [31:0] Paddr_out,Pwdata_out,Prdata;

assign Hrdata = Prdata;

top_module TOP_module_dut(Haddr,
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
                            Hready_out );

Ahb_master AHB_master_dut(  Hclk,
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

apb_interface APB_interface_dut(Pwrite,
                            Pwrite_out,
                            Penable,
                            Penable_out,
                            Pselx,
                            Pselx_out,
                            Paddr,
                            Paddr_out,
                            Pwdata,
                            Pwdata_out,
                            Prdata
                            );                                                

initial 
    begin
        Hclk = 0;
        forever #10 Hclk = ~Hclk;
    end
    

task reset();
    begin
        @(posedge Hclk)
            Hresetn = 0;
        @(posedge Hclk)
            Hresetn = 1; 
    end
endtask


initial 
    begin
        reset();
        AHB_master_dut.single_write;
        #60;
        AHB_master_dut.single_read;
        #60 $finish;
    end



endmodule