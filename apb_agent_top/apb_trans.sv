



class apb_xtn extends uvm_sequence_item;
        `uvm_object_utils(apb_xtn)
        rand bit PRESET_n;
        rand bit PWRITE_i;
        rand bit [2:0] PADDR_i;
        rand bit [7:0] PWDATA_i;

        bit PSEL_i,PENABLE_i;
        bit PREADY_o,PSLVRR_o;
        bit [7:0]PRDATA_o;


        function new(string name="apb_xtn");
                super.new(name);
        endfunction

        function void do_print(uvm_printer printer);
                super.do_print(printer);
                printer.print_field("PRESET_n",PRESET_n,1,UVM_BIN);
                printer.print_field("PWRITE_i",PWRITE_i,1,UVM_BIN);
                printer.print_field("PADDR_i",PADDR_i,3,UVM_BIN);
                printer.print_field("PWDATA_i",PWDATA_i,8,UVM_BIN);
                printer.print_field("PRDATA_o",PRDATA_o,8,UVM_BIN);
                printer.print_field("PREADY_o",PREADY_o,1,UVM_BIN);
                printer.print_field("PSLVRR_o",PSLVRR_o,1,UVM_BIN);
        endfunction


endclass

