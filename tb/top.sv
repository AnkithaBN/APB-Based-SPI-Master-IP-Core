


module top;
        import apb_spi_pkg::*;
        import uvm_pkg::*;
        `include "uvm_macros.svh"
        bit clk;
        bit spi_interrupt_request_o;

        always
        begin
                #10 clk = ~clk;
        end
        apb_if a_vif(clk);
        spi_if vif(clk);
        spi_top_module DUT (.PCLK(a_vif.PCLK),
                                .PRESET_n(a_vif.PRESET_n),
                                .PADDR_i(a_vif.PADDR_i),
                                .PWRITE_i(a_vif.PWRITE_i),
                                .PSEL_i(a_vif.PSEL_i),
                                .PENABLE_i(a_vif.PENABLE_i),
                                .PWDATA_i(a_vif.PWDATA_i),
                                .miso_i(vif.miso_i),
                                .ss_o(vif.ss_o),
                                .sclk_o(vif.sclk_o),
                                .spi_interrupt_request_o(spi_interrupt_request_o),
                                .mosi_o(vif.mosi_o),
                                .PRDATA_o(a_vif.PRDATA_o),
                                .PREADY_o(a_vif.PREADY_o),
                                .PSLVRR_o(a_vif.PSLVRR_o));
        initial
                begin
                uvm_config_db #(virtual apb_if)::set(null,"*","apbif",a_vif);
                uvm_config_db #(virtual spi_if)::set(null,"*","spiif",vif);
                run_test();
                end

endmodule

