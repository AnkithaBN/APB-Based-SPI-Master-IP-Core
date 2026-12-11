




interface apb_if(input bit clk);
        logic PRESET_n,PSEL_i,PENABLE_i;
        logic [2:0]PADDR_i;
        logic[7:0]PWDATA_i;
        logic PWRITE_i;
        logic PCLK;
        assign PCLK=clk;

        logic[7:0]PRDATA_o;
        logic PREADY_o,PSLVRR_o;

        clocking apb_drv_cb@(posedge PCLK);
                default input #1 output #1;
                output PRESET_n;
                output PSEL_i;
                output PENABLE_i;
                output PWRITE_i;
                output PADDR_i;
                output PWDATA_i;
                input PRDATA_o;
                input PREADY_o;
                input PSLVRR_o;
        endclocking

        clocking apb_mon_cb@(posedge PCLK);
                default input #1 output #1;
                input PRESET_n;
                input PSEL_i;
                input PENABLE_i;
                input PWRITE_i;
                input PADDR_i;
                input PWDATA_i;
                input PRDATA_o;
                input PREADY_o;
                input PSLVRR_o;

        endclocking

        modport APB_DRV_MP(clocking apb_drv_cb);
        modport APB_MON_MP(clocking apb_mon_cb);



property signal_stable;
        @(posedge clock) $rose(PSEL)|->($stable(PWRITE) && $stable(PADDR) && $stable(PWDATA)) until PREADY[->1];
endproperty

property penable_stable;
        @(posedge clock) $rose(PENABLE)|->($stable(PSEL) && $stable(PENABLE)) until PREADY[->1];
endproperty

property psel_to_pready;
        @(posedge clock) (PSEL && PENABLE) |-> ##[0:$]PREADY;
endproperty

property address_reseverd;
        @(posedge clock) PSEL |=>((PADDR!=3'b100) || (PADDR!=3'b110) || (PADDR!=3'b111));
endproperty

property penable_deassert;
        @(posedge clock) (!PSEL) |-> (!PENABLE);
endproperty

property valid_write_data_transfer;
        @(posedge clock) (PSEL && PENABLE && PWRITE) |-> (PWDATA!='hx);
endproperty

property valid_read_data_trasfer;
        @(posedge clock) (PSEL && PENABLE && PWRITE) |-> (PRDATA!='hx);
endproperty

property pready_low_at_start;
        @(posedge clock) (PSEL && (!PENABLE)) |-> (!PREADY);
endproperty

property pready_deasserte;
        @(posedge clock) (!PSEL) |-> (!PREADY);
endproperty

SIGNAL_STABLE : assert property(signal_stable)
                        $info("signal stability is verified");
                else
                        $error("signal stability is not verified");


PENABLE_STABLE : assert property(penable_stable)
                        $info("penable_stable signal stability is verified");
                else
                        $error("penable_stable signal stability is not verified");

PSEL_TO_PREADY : assert property(psel_to_pready)
                        $info("psel_to_pready signal is verified");
                else
                        $error("psel_to_pready signal is not verified");

ADDRESS_RESEVERD : assert property(address_reseverd)
                        $info("address_reseverd signal is verified");
                else
                        $error("address_reseverd signal is not verified");

PENABLE_DEASSERT : assert property(penable_deassert)
                        $info("penable_deassert signal is verified");
                else
                        $error("penable_deassert signal is not verified");

VALID_WRITE_DATA_TRANSFER : assert property(valid_write_data_transfer)
                        $info("valid_write_data_transfer signal is verified");
                else
                        $error("valid_write_data_transfer signal is not verified");

VALID_READ_DATA_TRANSFER : assert property(valid_read_data_trasfer)
                        $info("valid_read_data_trasfer signal is verified");
                else
                        $error("valid_read_data_trasfer signal is not verified");

PREADY_LOW_AT_START : assert property(pready_low_at_start)
                        $info("pready_low_at_start signal is verified");
                else
                        $error("pready_low_at_start signal is not verified");

PREADY_DEASSERTED : assert property(pready_deasserte)
                        $info("pready_deasserte signal is verified");
                else
                        $error("pready_deasserte signal is not verified");


endinterface

