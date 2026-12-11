


module spi_baud_generator(PCLK,PRESET_n,spiswai_i,cpol_i,cpha_i,ss_i,
                        sppr_i,spr_i,spi_mode_i,sclk_o, miso_recieve_sclk_o,
                        miso_recieve_sclk0_o,mosi_send_sclk_o,
                        mosi_send_sclk0_o,BaudRateDivisor_o);

        input PCLK,PRESET_n,spiswai_i,cpol_i,cpha_i,ss_i;
        input [2:0] sppr_i,spr_i;
        input [1:0] spi_mode_i;
        output reg sclk_o, miso_recieve_sclk_o,
                   miso_recieve_sclk0_o,
                   mosi_send_sclk_o,
                   mosi_send_sclk0_o;
        output [11:0]BaudRateDivisor_o;

        parameter RUN = 2'b00,
                  WAIT = 2'b01,
                  STOP = 2'b10;

        reg pre_sclk_s;
        reg [11:0]count_s;

        assign BaudRateDivisor_o = ((sppr_i + 1'b1) * ( 2 ** (spr_i + 1'b1)));

        always @ *
        begin
                pre_sclk_s = (cpol_i) ;
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                begin
                        count_s <= 0;
                        sclk_o <= pre_sclk_s;
                end
                else if ( (!ss_i) && (!spiswai_i) && (spi_mode_i == RUN || spi_mode_i == WAIT) )
                begin
                        if(count_s == ((BaudRateDivisor_o/2) - 1))
                        begin
                                sclk_o <= ~sclk_o;
                                count_s <= 0;
                        end
                        else
                                count_s <= count_s + 1'b1;
                        end
                else
                begin
                        sclk_o <= cpol_i;
                        count_s <= 0;
                end
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                        {miso_recieve_sclk_o, miso_recieve_sclk0_o} <= 0;

                else if( ( ((!cpha_i) && (cpol_i)) || ((cpha_i) && (!cpol_i)) )  )
                begin
                        if (sclk_o)
                        begin
                                if(count_s ==  ((BaudRateDivisor_o/2) - 1))
                                        miso_recieve_sclk0_o <= 1'b1;
                                else
                                        miso_recieve_sclk0_o <= 1'b0;
                        end
                        else
                        begin
                                miso_recieve_sclk_o<=1'b0;
                   miso_recieve_sclk0_o<=1'b0;
                        end
                end


                else if( ((!cpha_i && !cpol_i) || (cpha_i && cpol_i)) )
                begin
                        if (!sclk_o)
                        begin
                                if(count_s ==  ((BaudRateDivisor_o/2) - 1))
                                        miso_recieve_sclk_o <= 1'b1;
                                else
                                        miso_recieve_sclk_o <= 1'b0;
                                end
                        else
                        begin
                                miso_recieve_sclk_o<=1'b0;
                                miso_recieve_sclk0_o<=1'b0;
                        end
                end
                else
                begin
                        miso_recieve_sclk_o<=1'b0;
                        miso_recieve_sclk0_o<=1'b0;
                end
        end


        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                        {mosi_send_sclk_o, mosi_send_sclk0_o} <= 0;

                else if (((!cpha_i && cpol_i) || (cpha_i && !cpol_i)) && (!ss_i) )
                begin
                        if (sclk_o)
                        begin
                                if(count_s ==  ((BaudRateDivisor_o/2) - 2))
                                        mosi_send_sclk0_o <= 1'b1;
                                else
                                        mosi_send_sclk0_o <= 1'b0;
                        end
                        else
                        begin
                                mosi_send_sclk_o<=1'b0;
                                mosi_send_sclk0_o<=1'b0;
                        end
                end

                else if( ((!cpha_i && !cpol_i) || (cpha_i && cpol_i)) && (!ss_i) )
                begin
                        if (!sclk_o)
                        begin
                                if(count_s ==  ((BaudRateDivisor_o/2) - 2))
                                        mosi_send_sclk_o <= 1'b1;
                                else
                                        mosi_send_sclk_o <= 1'b0;
                        end
                        else
                        begin
                                mosi_send_sclk_o<=1'b0;
                                mosi_send_sclk0_o<=1'b0;
                        end
                end

                else
                begin
                        mosi_send_sclk_o<=1'b0;
                        mosi_send_sclk0_o<=1'b0;
                end
        end


endmodule

