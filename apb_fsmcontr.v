module apb_fsmcontr (Hclk,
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
                     Pwdata
                     );

//--------------------------- input and output ports------------------------------------
 input                 Hclk,Hresetn; 
 input                 Valid, Hwrite_reg,Hwrite;
 input          [2:0]  Temp_selx;
 input          [31:0] Haddr_1,Haddr_2,Hwdata_1,Hwdata_2;
 input          [31:0] Prdata;
 output     reg        Pwrite,Penable,Hready_out;
 output     reg [2:0]  Pselx;
 output     reg [31:0] Paddr,Pwdata;
 output         [1:0]  Hresp;
 output         [31:0] Hrdata;  

 reg               Pwrite_temp,Penable_temp;
 reg        [2:0]  Pselx_temp;
 reg        [31:0] Pwdata_temp,Paddr_temp;
 reg               Hreadyout_temp;
 reg        [2:0]  present,next;

 parameter  St_idle     =0 ,
            St_wwait    =1 ,
            St_WriteP   =2 ,
            St_WenableP =3 ,
            St_Write    =4 ,
            St_Wenable  =5 ,
            St_Renable  =6 ,
            St_Read     =7 ;

always @(posedge Hclk) 
    begin
        if(~Hresetn)
            begin
                present <= St_idle;
            end
        else
            begin
                present <= next;
            end    
    end

always @(*) 
    begin
        next <= St_idle;
        Paddr_temp <= 0;
        Pwdata_temp <= 0;
        Pwrite_temp <= 0;
        Penable_temp <= 0;
        Hreadyout_temp <= 0;
        Pselx_temp <= 0; 
        case (present)
            St_idle :     begin 
                                Hreadyout_temp <= 1;
                                if(~Valid)
                                    next <= St_idle;
                                else if(Valid && Hwrite)
                                    next <= St_wwait;
                                else if(Valid && !Hwrite)
                                    next <= St_Read; 
                          end 

            St_wwait :    begin
                                Hreadyout_temp <= 1;
                                if(Valid)
                                    next <= St_WriteP;   
                                else
                                    next <= St_Write;
                          end 

            St_Read :     begin
                                Paddr_temp     <=   Haddr_1;
                                Pwrite_temp    <=   0;
                                Pselx_temp     <=   Temp_selx;
                                Hreadyout_temp <=   0;
                                next           <=   St_Renable;
                          end  
                                                            
            St_Renable :  begin
                                Penable_temp   <= 1;
		                        Hreadyout_temp <= 1;
		                        Paddr_temp     <= Haddr_2;
		                        Pselx_temp     <= Temp_selx;
                                if (~Valid)                                
                                    next <= St_idle;                                
                                else if (Valid && Hwrite)                                 
                                    next <= St_wwait;                                
                                else 
                                    next <= St_Read;      
                          end 

            St_Write :    begin
                                Hreadyout_temp <= 0;
                                Pwdata_temp <= Hwdata_1;
                                Pselx_temp <= Temp_selx;
                                Paddr_temp <= Haddr_1;
                                Pwrite_temp <= 1;    
                                if(Valid)                                
                                    next <= St_WenableP;                            
                                else                               
                                    next <= St_Wenable;                                   
                          end 

            St_WriteP :   begin
                                Paddr_temp <= Haddr_2;
                                Pwrite_temp <= 1;
                                Pselx_temp <= Temp_selx;
                                Pwdata_temp <= Hwdata_1;
                                next <= St_WenableP;
                          end 

            St_Wenable :  begin
                                Hreadyout_temp <= 1;
                                Penable_temp <=1;
                                Pwrite_temp <= 1;
                                Pwdata_temp <= Hwdata_1;
                                Paddr_temp <= Haddr_1;
                                Pselx_temp <= Temp_selx;
                                if (~Valid)                                 
                                    next <= St_idle;                                
                                else if(Valid && Hwrite)                               
                                    next <= St_wwait;                                 
                                else
                                    next <= St_Read;     
                          end 

            St_WenableP : begin
                                Hreadyout_temp <= 1;
                                Pwdata_temp <= Hwdata_2;
                                Pwrite_temp <= 1;
                                Penable_temp <= 1;
                                Pselx_temp <= Temp_selx;
                                Paddr_temp <= Haddr_1; 
                                if(Valid && Hwrite_reg)                                
                                    next <= St_WriteP;                                
                                else if (~Hwrite_reg)                                 
                                    next <= St_Read;                                   
                                else                               
                                    next <= St_Write;
                          end 


            default :     begin
                                next <= St_idle;
                          end   

        endcase

    end  


always@(posedge Hclk)
    begin
        if(~Hresetn)
            begin
                Paddr <= 0;
                Pwrite <= 0;
                Pwdata <= 0;
                Pselx <= 0;
                Penable <= 0;
                Hready_out <= 0;
            end
    else
            begin
                Paddr <= Paddr_temp;
                Pwrite <= Pwrite_temp;
                Pwdata <= Pwdata_temp;
                Pselx <= Pselx_temp;
                Penable <= Penable_temp;
                Hready_out <= Hreadyout_temp;
            end
    end

assign Hrdata = Prdata;
assign Hresp = 0;

endmodule