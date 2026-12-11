




module spi_top_module_tb();

        reg PCLK, PRESET_n, PWRITE_i, PSEL_i, PENABLE_i, miso_i;
        reg [7:0] PWDATA_i;
        reg [2:0] PADDR_i;
        wire ss_o, sclk_o, spi_interrupt_request_o, mosi_o, PREADY_o,
                PSLVRR_o;
        wire [7:0] PRDATA_o;
        integer i;

spi_top_module DUT (PCLK, PRESET_n, PADDR_i, PWRITE_i, PSEL_i, PENABLE_i,
                        PWDATA_i, miso_i,
                        ss_o, sclk_o, spi_interrupt_request_o, mosi_o,
                        PRDATA_o, PREADY_o, PSLVRR_o);

always
begin
        #5;
        PCLK = 1'b1;
        #5;
        PCLK = 1'b0;
end

task rst();
        begin
        #5;
        PRESET_n = 1'b0;
        #15;
        PRESET_n = 1'b1;
        end
endtask


task write_registers(input [7:0]x,input [7:0]y,input [7:0]z);
        begin

        @(negedge PCLK);
        PADDR_i = 3'd0;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b0;
        PWDATA_i = x;

        @(negedge PCLK);
        PADDR_i = 3'd0;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b1;
        PWDATA_i = x;

        @(negedge PCLK);
        wait(PREADY_o)
        PENABLE_i = 1'b0;



        @(negedge PCLK);
        PADDR_i = 3'd1;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b1;
        PWDATA_i = y;

        @(negedge PCLK);
        wait(PREADY_o)
        PENABLE_i = 1'b0;



        @(negedge PCLK);
        PADDR_i = 3'd2;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b1;
        PWDATA_i = z;

        @(negedge PCLK);
        wait(PREADY_o)
        PENABLE_i = 1'b0;

        end
endtask

task data_reg(input [7:0]x);
        begin

        @(negedge PCLK);
        PADDR_i = 3'd5;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b0;
        PWDATA_i = x;

        @(negedge PCLK);
        PADDR_i = 3'd5;
        PWRITE_i = 1'b1;
        PSEL_i = 1'b1;
        PENABLE_i = 1'b1;
        PWDATA_i = x;

        @(negedge PCLK);
        wait(PREADY_o)
        PENABLE_i = 1'b0;

        end
endtask

        //Task 1 Cpol low & lsbfe high
        task miso_01(input [7:0] miso_data);
        begin
                wait(~ss_o)
                //miso_i = miso_data[0];
                for(i=0;i<=7;i=i+1)
                begin
                        @(posedge sclk_o)
                        miso_i = miso_data[i];
                end
        end
        endtask


        //Task 2 Cpol low & lsbfe low
        task miso_00(input [7:0] miso_data);
        begin
                wait(~ss_o)
                for(i=7;i>=0;i=i-1)
                begin
                        @(negedge sclk_o)
                        miso_i = miso_data[i];
                end
        end
        endtask


        //Task 3 Cpol high & lsbfe low
        task miso_10(input [7:0] miso_data);
        begin
                wait(~ss_o)
                for(i=7;i>=0;i=i-1)
                begin
                        @(negedge sclk_o)
                        miso_i = miso_data[i];
                end
        end
        endtask


        //Task 4 Cpol high & lsbfe high
        task miso_11(input [7:0] miso_data);
        begin
                wait(~ss_o)
                //miso_i = miso_data[0];
                for(i=0;i<=7;i=i+1)
                begin
                        @(posedge sclk_o)
                        miso_i = miso_data[i];
                end
        end
        endtask

        /*task for reading the data from CR1, CR2, BR registers in SPI Controllers */

        task read_data;
        begin
                @(negedge PCLK)
                PADDR_i=3'b000; //refers to Control Register 1 (CR1) of SPI Controller
                PWRITE_i=1'b0; //while reading the write input must be off / low
                PSEL_i=1'b1;
                PENABLE_i=1'b0; //SEL=1, Enable=0 SPI Controller goes to Setup state

                @(negedge PCLK)
                PADDR_i=3'b000;
                PWRITE_i=1'b0;
                PSEL_i=1'b1;
                PENABLE_i=1'b1; //SEL=1, Enable=1 SPI Controller goes to Enable state

                @(negedge PCLK)
                wait(PREADY_o)
                PENABLE_i=1'b0; // SPI Controller goes to Setup state


                @(negedge PCLK)
                PADDR_i=3'b001; //refers to Control Register 2 (CR2) of SPI Controller
                PWRITE_i=1'b0;
                PSEL_i=1'b1;
                PENABLE_i=1'b1; //SEL=1, Enable=1 SPI Controller goes to Enable state


                @(negedge PCLK)
                wait(PREADY_o)
                PENABLE_i=1'b0; // SPI Controller goes to Setup state


                @(negedge PCLK)
                PADDR_i=3'b010; //refers to Baudrate register (BR) of SPI Controller
                PWRITE_i=1'b0;
                PSEL_i=1'b1;
                PENABLE_i=1'b1; //SEL=1, Enable=1 SPI Controller goes to Enable state

                @(negedge PCLK)
                wait(PREADY_o)
                PENABLE_i=1'b0; // SPI Controller goes to Setup state

                @(negedge PCLK)
                PADDR_i=3'b101; //refers to Data register (DR) of SPI Controller
                PWRITE_i=1'b0;
                PSEL_i=1'b1;
                          PENABLE_i=1'b1; //SEL=1, Enable=1 SPI Controller goes to Enable state

                @(negedge PCLK)
                wait(PREADY_o)
                PENABLE_i=1'b0;


        end
        endtask

initial
begin
        rst;
        write_registers(8'b01011110, 8'b00000000, 8'b00000001);
        data_reg(8'b10101011);
        //data_reg(8'd5);
        //miso(8'b1);
        miso_10(8'b10101011); //refers to data from peripheral
        read_data;
        #1000 $finish;
end
endmodule

