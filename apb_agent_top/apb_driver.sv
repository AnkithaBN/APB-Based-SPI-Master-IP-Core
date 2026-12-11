


class apb_driver extends uvm_driver #(apb_xtn);
        `uvm_component_utils(apb_driver);

        virtual apb_if.APB_DRV_MP vif;
        apb_agent_cfg agt_cfg;

        function new(string name = "apb_driver",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                if(!uvm_config_db#(apb_agent_cfg)::get(this,"","apb_agent_cfg",agt_cfg))//check
                        `uvm_fatal("apb_driver","failed to fetch")
        endfunction

        function void connect_phase(uvm_phase phase);
                vif=agt_cfg.a_vif;
        endfunction

        task run_phase(uvm_phase phase);

                        reset_dut;

                forever
                begin
                        seq_item_port.get_next_item(req);
                        send_to_dut(req);
                        seq_item_port.item_done();
                end
        endtask

        task send_to_dut(apb_xtn xtn);

                repeat(3)
                @(vif.apb_drv_cb)
                vif.apb_drv_cb.PRESET_n <= 1'b1;
                vif.apb_drv_cb.PADDR_i  <= xtn.PADDR_i;
                vif.apb_drv_cb.PWRITE_i <= xtn.PWRITE_i;
                vif.apb_drv_cb.PSEL_i   <= 1'b1;
                vif.apb_drv_cb.PENABLE_i<= 1'b0;

                if(xtn.PWRITE_i == 1'b1)
                        vif.apb_drv_cb.PWDATA_i <= xtn.PWDATA_i;

                @(vif.apb_drv_cb)
                vif.apb_drv_cb.PENABLE_i <= 1'b1;

                wait(vif.apb_drv_cb.PREADY_o)
                if(xtn.PWRITE_i == 1'b0)
                        xtn.PRDATA_o = vif.apb_drv_cb.PRDATA_o;

                @(vif.apb_drv_cb)
                vif.apb_drv_cb.PSEL_i   <= 1'b0;
                vif.apb_drv_cb.PENABLE_i<= 1'b0;
                `uvm_info("APB_DRV :%0s",xtn.sprint,UVM_LOW)

        endtask
        task reset_dut;
                @(vif.apb_drv_cb)
                vif.apb_drv_cb.PRESET_n <= 1'b0;

        endtask


endclass

