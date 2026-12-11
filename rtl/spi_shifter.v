




module spi_shifter(PCLK, PRESET_n, ss_i, send_data_i, lsbfe_i, cpha_i,
                cpol_i, miso_recieve_sclk_i, miso_recieve_sclk0_i,
                mosi_send_sclk_i, mosi_send_sclk0_i, data_mosi_i, miso_i,
                recieve_data_i, mosi_o, data_miso_o);

        input PCLK, PRESET_n, ss_i, send_data_i, lsbfe_i, cpha_i,
                        cpol_i, miso_recieve_sclk_i, miso_recieve_sclk0_i,
                        mosi_send_sclk_i, mosi_send_sclk0_i, miso_i,
                        recieve_data_i;
        input [7:0] data_mosi_i;
        output reg mosi_o;
        output reg[7:0]data_miso_o;

        reg [7:0]shift_reg, temp_reg;
        reg [2:0]count,count1,count2,count3;

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        shift_reg <= 8'b0;
                else if(send_data_i)
                        shift_reg <= data_mosi_i;
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                begin
                        mosi_o <= 1'b0;
                        count <= 3'b0;
                        count1 <= 3'd7;
                end
                else
                begin
                        if(!ss_i)
                        begin
                                if( cpha_i ^ cpol_i ) // 01 or 10
                                begin
                                        if (lsbfe_i)
                                        begin
                                                if (count <= 3'd7)
                                                begin
                                                        if(mosi_send_sclk0_i)
                                                        begin
                                                                mosi_o <= shift_reg[count];
                                                                count <= count+ 3'b1;
                                                        end
                                                end
                                                else //count exceeds 7
                                                begin
                                                        count <= 3'b0;
                                                end
                                        end
                                        else // !lsbfe
                                        begin
                                                if (count1 >= 3'd0)
                                                begin
                                                        if(mosi_send_sclk0_i)
                                                        begin
                                                                mosi_o <= shift_reg[count1];
                                                                count1 <= count1 - 3'b1;
                                                        end
                                                end
                                                else // count exceeds 0
                                                begin
                                                        count1 <= 3'd7;
                                                end
                                        end
                                end
                                else // cpha cpol 00 or 11
                                begin
                                        if (lsbfe_i)
                                        begin
                                                if (count <= 3'd7)
                                                begin
                                                        if(mosi_send_sclk_i)
                                                        begin
                                                                mosi_o <= shift_reg[count];
                                                                count <= count+3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count <= 3'b0;
                                                end
                                        end
                                        else
                                        begin
                                                if (count1 >= 3'd0)
                                                begin
                                                        if(mosi_send_sclk_i)
                                                        begin
                                                                mosi_o <= shift_reg[count1];
                                                                count1 <= count1 - 3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count1 <= 3'd7;
                                                end
                                        end
                                end
                        end
                end
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                begin
                        temp_reg <= 8'b0;
                        count2 <= 3'b0;
                        count3 <= 3'd7;
                end
                else
                begin
                        if(!ss_i)
                        begin
                                if( cpha_i ^ cpol_i )
                                begin
                                        if (lsbfe_i)
                                        begin
                                                if (count2 <= 3'd7)
                                                begin
                                                        if(miso_recieve_sclk0_i)
                                                        begin
                                                                temp_reg[count2] <= miso_i;
                                                                count2 <= count2 + 3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count2 <= 3'b0;
                                                end
                                        end
                                        else
                                        begin
                                                if (count3 >= 3'd0)
                                                begin
                                                        if(miso_recieve_sclk0_i)
                                                        begin
                                                                temp_reg[count3] <= miso_i;
                                                                count3 <= count3 - 3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count3 <= 3'd7;
                                                end
                                        end
                                end

                                else
                                begin
                                        if (lsbfe_i)
                                        begin
                                                if (count2 <= 3'd7)
                                                begin
                                                        if(miso_recieve_sclk_i)
                                                        begin
                                                                temp_reg[count2] <= miso_i;
                                                                count2 <= count2 + 3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count2 <= 3'b0;
                                                end
                                        end
                                        else
                                        begin
                                                if (count3 >= 3'd0)
                                                begin
                                                        if(miso_recieve_sclk_i)
                                                        begin
                                                                temp_reg[count3] <= miso_i;
                                                                count3 <= count3 - 3'b1;
                                                        end
                                                end
                                                else
                                                begin
                                                        count3 <= 3'd7;
                                                end
                                        end
                                end
                        end
                end
        end

        always @ *
                begin
                        data_miso_o = (recieve_data_i) ? temp_reg : 8'b0;
                end

endmodule

