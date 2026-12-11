




module spi_slave_select(PCLK, PRESET_n, mstr_i, spiswai_i,send_data_i,
                        spi_mode_i,BaudRateDivisor,tip_o,recieve_data_o,ss_o);

        input PCLK, PRESET_n, mstr_i, spiswai_i,send_data_i;
        input [1:0] spi_mode_i;
        input [11:0]BaudRateDivisor;
        output tip_o;
        output reg recieve_data_o,ss_o;

        parameter RUN = 2'b00,
                WAIT = 2'b01,
                STOP = 2'b10;

        reg [15:0] count_s;
        reg [15:0] target_s;
        reg rcv_s;

        always @ (*)
        begin
                target_s = (8 * BaudRateDivisor);
        end

        assign tip_o = ~ss_o;

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                begin
                        count_s <= 16'd0;
                        ss_o <= 1'b1;
                        rcv_s <= 1'b0;
                end
                else if( mstr_i && !spiswai_i && (spi_mode_i == RUN || spi_mode_i == WAIT))
                begin
                        if(send_data_i)
                        begin
                                ss_o <= 1'b0;
                                count_s <= 16'd0;
                        end
                        else if(count_s < (target_s-1))
                        begin
                                ss_o <= 1'b0;
                                count_s <= count_s + 1'b1;
                        end
                        else if(count_s == (target_s - 1))
                        begin
                                rcv_s <= 1'b1;
                                //ss_o <= 1'b1;
                                count_s <= 16'hFFFF;
                        end
                        else
                        begin
                                ss_o <= 1'b1;
                                rcv_s <= 1'b0;
                                count_s <= 16'hFFFF;
                        end
                end
                else
                begin
                        ss_o <= 1'b1;
                        rcv_s <= 1'b0;
                        count_s <= 16'hFFFF;
                end
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                        recieve_data_o <= 1'b0;
                else
                        recieve_data_o <= rcv_s;
        end

endmodule





