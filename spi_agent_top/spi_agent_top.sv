


class spi_agent_top extends uvm_env;
        `uvm_component_utils(spi_agent_top)
        spi_agent spi_agenth[];
        apb_spi_env_cfg env_cfgh;

        function new (string name="spi_agent_top", uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase );
                super.build_phase(phase);
                if(!uvm_config_db #(apb_spi_env_cfg):: get(this,"","apb_spi_env_cfg",env_cfgh))
                `uvm_fatal("config","spi_top not able to get the g")


                if(env_cfgh.has_spi)
                begin
                        spi_agenth=new[env_cfgh.no_of_spi];
                        foreach(spi_agenth[i])
                        begin

                                uvm_config_db#(spi_agent_cfg)::set(this,$sformatf("spi_agenth[%0d]*",i),"spi_agent_cfg",env_cfgh.spi_cfgh[i]);
                                spi_agenth[i] = spi_agent :: type_id :: create ($sformatf("spi_agenth[%0d]",i),this);

                        end
                end
        endfunction

endclass

