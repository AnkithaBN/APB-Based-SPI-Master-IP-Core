



class apb_agent_cfg extends uvm_object;
        `uvm_object_utils(apb_agent_cfg)
        uvm_active_passive_enum is_active=UVM_ACTIVE;
        virtual apb_if a_vif;
        static int  apb_snd_data;
        static int  apb_rcv_data;
        static int had_seqr;
        static int has_drv;

        function new(string name ="apb _agent_cfg");
                super.new(name);
        endfunction
endclass

