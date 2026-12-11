


class apb_spi_env_cfg extends uvm_object;
        `uvm_object_utils(apb_spi_env_cfg)
        function new(string name =  "apb_spi_env_cfg");
                super.new(name);
        endfunction

        spi_agent_cfg spi_cfgh[];
        apb_agent_cfg apb_cfgh[];

         int  has_apb=1 ;
         int  has_spi =1;
         int  has_sb =1;
         int no_of_apb=1;
         int no_of_spi=1;
endclass

