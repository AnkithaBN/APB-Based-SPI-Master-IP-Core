



module spi_apb_slave_interface(PCLK, PRESET_n, PADDR_i, PWRITE_i, PSEL_i, PENABLE_i,
        PWDATA_i, ss_i, miso_data_i, recieve_data_i, tip_i, PRDATA_o, mstr_o, cpol_o,
        cpha_o, lsbfe_o, spiswai_o, sppr_o, spr_o, spi_interrupt_request_o, PREADY_o,
        PSLVRR_o, send_data_o, mosi_data_o,spi_mode_o);


        input PCLK, PRESET_n, PWRITE_i, PSEL_i, PENABLE_i, ss_i, recieve_data_i, tip_i;
        input [2:0] PADDR_i;
        input [7:0] miso_data_i, PWDATA_i;
        output reg mstr_o, cpol_o, cpha_o, lsbfe_o, spiswai_o;
        output PREADY_o, PSLVRR_o ;
        output reg send_data_o, spi_interrupt_request_o;
        output reg [1:0]spi_mode_o ;
        output reg [7:0] PRDATA_o, mosi_data_o;
        output reg[2:0] sppr_o, spr_o;

        reg [1:0] state, next_state;
        reg [1:0] next_mode;
        reg [7:0]SPI_CR_1, SPI_CR_2, SPI_BR, SPI_SR, SPI_DR;
        reg ssoe, spif, sptef, modf, modfen, spe, sptie, spie;
        reg wr_enb, rd_enb;

        parameter IDLE   = 2'b00,
                  SETUP  = 2'b01,
                  ENABLE = 2'b10;

        parameter RUN =  2'b00,
                  WAIT = 2'b01,
                  STOP = 2'b10;


        //APB Present State Logic
        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        state <= IDLE;
                else
                        state <= next_state;
        end

        //APB Next State Logic
        always @ (*)
        begin
                next_state = IDLE;
                case (state)
                        IDLE : if (PSEL_i && !PENABLE_i) next_state = SETUP;
                                         else next_state = IDLE ;

                        SETUP : if (PSEL_i && !PENABLE_i) next_state = SETUP;
                                          else if (PSEL_i &&  PENABLE_i)
                                                  next_state = ENABLE;
                                          else next_state = IDLE;

                        ENABLE : if (PSEL_i) next_state = SETUP;
                                                else next_state = IDLE;

                        default: next_state = IDLE;
                        endcase
        end

        //SPI Present State Logic
        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        spi_mode_o <= RUN;
                else
                        spi_mode_o <= next_mode;
        end


        //SPI Next State Logic
        always @ (*)
        begin
                next_mode = RUN;
                case (spi_mode_o)
                        RUN : if(!spe) next_mode = WAIT;
                                else next_mode = RUN;

                        WAIT: if (spe) next_mode = WAIT;
                                else if (spiswai_o) next_mode = STOP;
                                else if (!spe) next_mode = RUN;
                                else next_mode = RUN;

                        STOP: if (!spiswai_o) next_mode = WAIT;
                                else if (spe) next_mode = RUN;
                                else next_mode = STOP;

                        default : next_mode = RUN;
                endcase
        end


        //APB O/P Signals
        assign PREADY_o = (state == ENABLE);
        assign PSLVRR_o = (state == ENABLE) ? (~tip_i) : 1'b0 ;

/*      assign wr_enb = (state == ENABLE && PWRITE_i);
        assign rd_enb = (state == ENABLE && !PWRITE_i);
*/
        always @ (*)
        begin
                wr_enb = (state == ENABLE && PWRITE_i);
                rd_enb = (state == ENABLE && !PWRITE_i);
        end


        //Write Operation
        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if(!PRESET_n)
                        {SPI_CR_1, SPI_CR_2, SPI_BR} <= 0;
                else if (wr_enb)
                begin
                        case (PADDR_i)
                                3'b000 : SPI_CR_1 <= PWDATA_i;
                                3'b001 : SPI_CR_2 <= (PWDATA_i);
                                3'b010 : SPI_BR <= (PWDATA_i);
                                //default : {SPI_CR_1, SPI_CR_2, SPI_BR} <= 0;
                        endcase
                end
                /*else
                        {SPI_CR_1, SPI_CR_2, SPI_BR} <= 0; */
        end

        //APB Read Data Path
        always @ (*)
        begin
                if (rd_enb)
                begin
                        case (PADDR_i)
                                3'b000 : PRDATA_o = SPI_CR_1;
                                3'b001 : PRDATA_o = SPI_CR_2;
                                3'b010 : PRDATA_o = SPI_BR;
                                3'b011 : PRDATA_o = SPI_SR;
                                3'b101 : PRDATA_o = SPI_DR;
                                default : PRDATA_o = 8'b0;
                        endcase
                end
                else
                        PRDATA_o = 8'b0;
        end

        always @ (*)
        begin
          lsbfe_o = SPI_CR_1[0];
          ssoe    = SPI_CR_1[1];
          cpha_o  = SPI_CR_1[2];
          cpol_o  = SPI_CR_1[3];
          mstr_o  = SPI_CR_1[4];
          sptie   = SPI_CR_1[5];
          spe     = SPI_CR_1[6];
          spie    = SPI_CR_1[7];

          spiswai_o = SPI_CR_2[1];
          modfen    = SPI_CR_2[4];

          spr_o  = SPI_BR[2:0];
          sppr_o = SPI_BR[6:4];

          modf = (!ss_i && mstr_o && modfen && !ssoe) ? 1'b1:1'b0;

/*        spi_interrupt_request_o = ( (!spie && !sptie) ||
                                           (spie && !sptie)  ||
                                           (!spie && sptie)  ||
                                          ( (spif) || (sptef) || (modf) ) )
                                        ? 1'b1:1'b0 ; */

          sptef = (SPI_DR == 8'b0);
          spif =  (SPI_DR != 8'b0);
        end

        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        SPI_SR <= {8'b00100000};
                else
                        SPI_SR <= {spif, 1'b0, sptef, modf, 4'b0000};
        end

        //Send Data Logic
        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        send_data_o <= 1'b0 ;
                else
                begin
                        if (!wr_enb)
                        begin
                                if( (SPI_DR==PWDATA_i) &&(SPI_DR!=miso_data_i)
                                &&((spi_mode_o== RUN) || (spi_mode_o == WAIT)) )
                                        send_data_o <= 1'b1;
                                else
                                        send_data_o <= 1'b0;
                        end
                        else
                                send_data_o <= 1'b0;
                end
        end

        //mosi_data_o
        always @ (posedge PCLK or negedge PRESET_n)
        begin
                if (!PRESET_n)
                        mosi_data_o <= 8'b0;
                else
                begin
                        if ( (SPI_DR == PWDATA_i) && (SPI_DR != miso_data_i)
                                && ( (spi_mode_o == RUN) || (spi_mode_o == WAIT) ) )
                                mosi_data_o <= SPI_DR;
                        else
                                mosi_data_o <= mosi_data_o;
                end
        end

        //SPI_DR
        always@(posedge PCLK or negedge PRESET_n)
   begin
      if(!PRESET_n)
                                SPI_DR<=8'b00;
                else if(wr_enb)
                begin
                                        if(PADDR_i==3'b101)
                                                SPI_DR<=PWDATA_i;
                else
                SPI_DR<=SPI_DR;
                end
                else
                begin
                        if( (SPI_DR==PWDATA_i) & (SPI_DR !=miso_data_i) &
                        ((spi_mode_o == RUN)||(spi_mode_o==WAIT))  )
                                        SPI_DR<=8'b0;
                        else
                        begin
                                if( ((spi_mode_o == RUN)||(spi_mode_o==WAIT))
                                        & (recieve_data_i))
                                        SPI_DR<=miso_data_i;
                                else
                                        SPI_DR<=SPI_DR;
                        end
                end
        end

        //spi interrupt request
        always @ (*)
        begin
                if ( !spie && !sptie )
                        spi_interrupt_request_o = 1'b0;
                else if ( spie && !sptie && (spif || modf) )
                        spi_interrupt_request_o = 1'b1;
                else if ( sptie && !spie )
                        spi_interrupt_request_o = sptef;
                else if ( spif || modf || sptef )
                        spi_interrupt_request_o = 1'b1;
                else
                        spi_interrupt_request_o = 1'b0;
        end

endmodule


