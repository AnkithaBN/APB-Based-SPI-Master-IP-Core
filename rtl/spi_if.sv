



interface spi_if(input bit clk);
        logic sclk_o,ss_o,mosi_o,miso_i;

        clocking spi_drv_cb @(posedge clk);
                default input #1 output #1;
                output miso_i;
                input mosi_o;
                input ss_o;
                input sclk_o;
        endclocking
        clocking spi_mon_cb@(posedge clk);
                default input #1 output #1;
                input miso_i;
                input mosi_o;
                input ss_o;
                input sclk_o;
        endclocking

        modport SPI_DRV_MP(clocking spi_drv_cb);
        modport SPI_MON_MP(clocking spi_mon_cb);

endinterface

