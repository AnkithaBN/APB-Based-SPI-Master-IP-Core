



class apb_agent extends uvm_agent;
        `uvm_component_utils(apb_agent)
        apb_sequencer apb_seqrh;
        apb_driver   apb_drvh;
        apb_monitor  apb_monh;
        apb_agent_cfg apb_cfgh;
        function new(string name = "apb_agent",uvm_component parent);
                super.new(name,parent);
        endfunction
        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                if(!uvm_config_db #(apb_agent_cfg) :: get (this,"","apb_agent_cfg",apb_cfgh))
                        `uvm_fatal(get_full_name,"not able get in apb agent have you set it")
                if(apb_cfgh.is_active==UVM_ACTIVE)
                begin
                        apb_seqrh =apb_sequencer :: type_id :: create("apb_seqrh",this);
                        apb_drvh  =apb_driver    :: type_id :: create("apb_drvh",this);
                end
                apb_monh  =apb_monitor    :: type_id :: create("apb_monh",this);
        endfunction
        function void connect_phase(uvm_phase phase);
                super.connect_phase(phase);
                if(apb_cfgh.is_active==UVM_ACTIVE)
                apb_drvh.seq_item_port.connect(apb_seqrh.seq_item_export);
        endfunction
endclass

