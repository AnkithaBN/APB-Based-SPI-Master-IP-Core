



class apb_agent_top extends uvm_env;
        `uvm_component_utils(apb_agent_top)
        apb_agent apb_agenth[];
        apb_spi_env_cfg env_cfgh;
extern function new(string name = "apb_agent_top",uvm_component parent);
extern function void build_phase(uvm_phase phase);
endclass




function void apb_agent_top::build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db #(apb_spi_env_cfg) :: get (this,"","apb_spi_env_cfg",env_cfgh))
                        `uvm_fatal("config","spi_top not able to get the cfg() have you set it in test")
                apb_agenth=new[env_cfgh.no_of_apb];
        if(env_cfgh.has_apb)
        begin
                foreach(apb_agenth[i])
                        begin
                                apb_agenth[i] =apb_agent::type_id::create($sformatf("apb_agenth[%0d]",i),this);
                                uvm_config_db #(apb_agent_cfg)::set(this,$sformatf("apb_agenth[%0d]*",i),"apb_agent_cfg",env_cfgh.apb_cfgh[i]);
                        end
                end
endfunction

function apb_agent_top::new(string name = "apb_agent_top",uvm_component parent);
                super.new(name,parent);
endfunction


