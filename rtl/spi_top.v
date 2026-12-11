



module spi_top_module(PCLK, PRESET_n, PADDR_i, PWRITE_i, PSEL_i, PENABLE_i,
                        PWDATA_i, miso_i,
                        ss_o, sclk_o, spi_interrupt_request_o, mosi_o,
                        PRDATA_o, PREADY_o, PSLVRR_o);
        input PCLK, PRESET_n, PWRITE_i, PSEL_i, PENABLE_i, miso_i;
        input [2:0] PADDR_i;
        input [7:0] PWDATA_i;
        output ss_o, sclk_o, spi_interrupt_request_o, mosi_o, PREADY_o,
                PSLVRR_o;
        output [7:0] PRDATA_o;

        wire [11:0]w; //baud rate divisor
        wire w1,w2,w3,w4; //miso mosi recieve send sclk sclk0
        wire s; //slave select
        //wire spimode; //spi mode
        wire spiswai; //spiswai
        wire cpha, cpol;
        wire [1:0]spimode;
        wire [2:0] spr, sppr;
        wire mstr;
        wire send_data;
        wire recieve_data, tip;
        wire [7:0]data_miso, data_mosi;
        wire lsbfe;

        spi_baud_generator m1 (PCLK,PRESET_n,spiswai,cpol,cpha,ss_o,
                        sppr,spr,spimode,sclk_o, w1 , w2 ,w3, w4,w);

        spi_slave_select m2 (PCLK, PRESET_n, mstr, spiswai,send_data,
                        spimode,w,tip,recieve_data,ss_o);

        spi_apb_slave_interface m3 (PCLK, PRESET_n, PADDR_i, PWRITE_i, PSEL_i, PENABLE_i,
        PWDATA_i, ss_o, data_miso, recieve_data, tip, PRDATA_o, mstr, cpol,
        cpha, lsbfe, spiswai, sppr, spr, spi_interrupt_request_o, PREADY_o,
        PSLVRR_o, send_data, data_mosi ,spimode);

        spi_shifter m4 (PCLK, PRESET_n, ss_o, send_data, lsbfe, cpha,
                cpol, w1 ,w2, w3, w4 , data_mosi, miso_i,
                recieve_data, mosi_o, data_miso);

        endmodule
