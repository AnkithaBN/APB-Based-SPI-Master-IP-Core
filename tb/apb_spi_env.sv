


class apb_spi_env extends uvm_env;
        `uvm_component_utils(apb_spi_env)
        spi_agent_top spi_toph;
        apb_agent_top apb_toph;
        apb_spi_env_cfg env_cfgh;
        scoreboard sb;
//      v_sequence    v_seqh;
        //v_sequencer   v_seqrh;
        function new(string name ="apb_spi_env",uvm_component parent);
                super.new(name,parent);
        endfunction
        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                if(!uvm_config_db #(apb_spi_env_cfg)::get(this,"","apb_spi_env_cfg",env_cfgh))
                        `uvm_fatal(get_full_name,"env not able to get cfg have you set it in test")
                if(env_cfgh.has_spi)
                        spi_toph = spi_agent_top::type_id::create("spi_toph",this);
                if(env_cfgh.has_apb)
                       apb_toph = apb_agent_top :: type_id :: create("apb_toph",this);
                if(env_cfgh.has_sb)
                sb = scoreboard::type_id::create("sb",this);

        endfunction
        function void connect_phase(uvm_phase phase);
                super.connect_phase(phase);
                if(env_cfgh.has_sb)
                begin
                        if(env_cfgh.has_apb)
                        begin
                                for(int i = 0; i < env_cfgh.no_of_apb ; i++ )
                                        apb_toph.apb_agenth[i].apb_monh.mp.connect(sb.fifo_apb[i].analysis_export);
                        end
                        if(env_cfgh.has_spi)
                        begin
                                for(int i = 0; i < env_cfgh.no_of_spi ; i++ )
                                        spi_toph.spi_agenth[i].spi_monh.mp.connect(sb.fifo_spi[i].analysis_export);
                        end
                end

        endfunction

endclass

