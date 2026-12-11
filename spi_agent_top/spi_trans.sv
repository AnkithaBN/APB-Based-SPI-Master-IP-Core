



class spi_trans extends uvm_sequence_item;

        `uvm_object_utils(spi_trans)

        bit sclk_o;
        bit ss_o;
        rand logic [7:0]miso_i;
        bit [7:0]mosi_o;

        function new(string name="spi_trans");
                super.new(name);
        endfunction
        function void do_print(uvm_printer printer);
                super.do_print(printer);
                printer.print_field("MISO_i",miso_i,8,UVM_BIN);
                printer.print_field("SS_o",ss_o,1,UVM_BIN);
                printer.print_field("SCLK_o",sclk_o,1,UVM_BIN);
                printer.print_field("MOSI_o",mosi_o,8,UVM_BIN);
        endfunction
endclass

