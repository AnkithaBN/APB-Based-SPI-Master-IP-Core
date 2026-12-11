



class apb_monitor extends uvm_monitor;
        `uvm_component_utils(apb_monitor);

        virtual apb_if.APB_MON_MP vif;
        apb_agent_cfg agt_cfg;
        uvm_analysis_port#(apb_xtn) mp;
        apb_xtn xtn;

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                if(!uvm_config_db#(apb_agent_cfg)::get(this,"","apb_agent_cfg",agt_cfg))
                        `uvm_fatal("appb_m","cannot fetch cfg data")
                xtn=apb_xtn::type_id::create("xtn");
                mp=new("mp",this);
        endfunction

        function void connect_phase(uvm_phase phase);
                vif=agt_cfg.a_vif;
        endfunction

        task run_phase(uvm_phase phase);
                forever
                begin
                        collect_data();
                end

        endtask

        task collect_data();

                wait(vif.apb_mon_cb.PENABLE_i && vif.apb_mon_cb.PREADY_o)
                        xtn.PRESET_n    = vif.apb_mon_cb.PRESET_n;
                        xtn.PADDR_i     = vif.apb_mon_cb.PADDR_i;
                        xtn.PWRITE_i    = vif.apb_mon_cb.PWRITE_i;
                        xtn.PSEL_i      = vif.apb_mon_cb.PSEL_i;
                        xtn.PENABLE_i   = vif.apb_mon_cb.PENABLE_i;

                if(vif.apb_mon_cb.PWRITE_i)
                        xtn.PWDATA_i = vif.apb_mon_cb.PWDATA_i;
                else
                begin
                        xtn.PRDATA_o    = vif.apb_mon_cb.PRDATA_o;
                        xtn.PREADY_o    = vif.apb_mon_cb.PREADY_o;
                        xtn.PSLVRR_o    = vif.apb_mon_cb.PSLVRR_o;
                end
                `uvm_info("APB_MON: %0s",xtn.sprint,UVM_LOW)
                mp.write(xtn);
                @(vif.apb_mon_cb);
        endtask



extern function new(string name = "apb_monitor",uvm_component parent);
endclass

function apb_monitor::new(string name="apb_monitor",uvm_component parent);
        super.new(name,parent);
endfunction

