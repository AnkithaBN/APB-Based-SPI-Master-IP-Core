


class scoreboard extends uvm_scoreboard;

        `uvm_component_utils(scoreboard)


        uvm_tlm_analysis_fifo#(apb_xtn) fifo_apb[];
        uvm_tlm_analysis_fifo#(spi_trans) fifo_spi[];

        apb_xtn apbcov_data, axtn;
        spi_trans spicov_data, sxtn;
        apb_spi_env_cfg m_env_cfg;

        int data_same , data_not_same;


 
        covergroup apb_covergroup;
                option.per_instance=1;  // coverage is collected separately for each instance of covergroup 

                Preset:         coverpoint apbcov_data.PRESET_n {bins rst={0,1};}
                Address:        coverpoint apbcov_data.PADDR_i  {bins addr[] = {0,1,2,3,5};}
                Pselect :       coverpoint apbcov_data.PSEL_i   {bins sel = {0,1};}
                Penable :       coverpoint apbcov_data.PENABLE_i        {bins enb = {0,1};}
                Write :         coverpoint apbcov_data.PWRITE_i         {bins wr[] = {0,1};}
                Pready :        coverpoint apbcov_data.PREADY_o         {bins rdy = {0,1};}
                SError :        coverpoint apbcov_data.PSLVRR_o         {bins err = {0,1};}
                Wr_Data :       coverpoint apbcov_data.PWDATA_i         {bins wdata_low = {[8'h00:8'h7f]};
                                                         bins wdata_high = {[8'h80:8'hff]};}
                Rd_Data :       coverpoint apbcov_data.PRDATA_o         {bins rdata_low = {[8'h00:8'h7f]};
                                                         bins rdata_high = {[8'h80:8'hff]};}
                PselectXPenable :       cross Pselect,Penable;
                PselectXPenableXPready :        cross Pselect,Penable,Pready;
        endgroup


        covergroup spi_covergroup;
                option.per_instance = 1;

                SlaveSelect :   coverpoint spicov_data.ss_o     {bins ss = {0,1};}
                Miso :          coverpoint spicov_data.miso_i   {bins miso_low= {[8'h00 : 8'h7f]};
                                                                 bins miso_mid = {[8'h80 : 8'hff]};}
                Mosi :          coverpoint spicov_data.mosi_o   {bins mosi_low = {[8'h00 : 8'h62]};
                                                                 bins mosi_high= {[8'h80 : 8'hff]};}
        endgroup

        function new(string name="scoreboard",uvm_component parent);
                super.new(name,parent);
                apb_covergroup=new();
                spi_covergroup=new();
        endfunction

        function void build_phase(uvm_phase phase);
                if(!uvm_config_db#(apb_spi_env_cfg)::get(this,"","apb_spi_env_cfg",m_env_cfg))
                        `uvm_fatal("scoreboard","Cannot get env_cfg")
                fifo_apb = new[m_env_cfg.no_of_apb];
                fifo_spi = new[m_env_cfg.no_of_spi];

                foreach(fifo_apb[i])
                        fifo_apb[i] = new($sformatf("fifo_apb[%0d]",i),this);
                foreach(fifo_spi[i])
                        fifo_spi[i] = new($sformatf("fifo_spi[%0d]",i),this);
        endfunction


        task run_phase(uvm_phase phase);
        fork
        begin
                forever
                begin
                        fifo_apb[0].get(axtn);
                        apbcov_data = new axtn;
                        apb_covergroup.sample();
                        compare_data1();
                     // compare_data();  
                end
        end
        begin
                forever
                begin
                        fifo_spi[0].get(sxtn);
                        spicov_data = new sxtn;
                        spi_covergroup.sample();
                        compare_data();
                end
        end
        join
        endtask

        task compare_data();
                wait(sxtn != null)
                wait(axtn != null)

                 // MOSI AND PWDATA

                if(axtn.PWRITE_i && (axtn.PADDR_i == 3'b101))
                begin
                        if(axtn.PWDATA_i == sxtn.mosi_o)
                        begin
                                $display("PWDATA = %0b at %0t", axtn.PWDATA_i, $time);
                                $display("MOSI = %0b  at %0t", sxtn.mosi_o, $time);
                                data_same++;
                                $display(" ------------MOSI_DATA MATCHED at %0t---------------\n", $time);
                        end
                        else
                        begin
                                $display("WDATA = %0b  at %0t", axtn.PWDATA_i, $time);
                                $display("MOSI = %0b  at %0t", sxtn.mosi_o, $time);
                                data_not_same++;
                                $display("-----------------COMPARE_MOSI_DATA MISMATCH at %0t---------------------",$time);
                        end
                end

        endtask   

        task compare_data1();
                wait(sxtn != null)
                wait(axtn != null)

                if((axtn.PWRITE_i == 1'b0) && (axtn.PADDR_i == 3'b101))
                begin
                        if(axtn.PRDATA_o == sxtn.miso_i)
                        begin
                                $display("PRDATA_o = %0b at %0t",  axtn.PRDATA_o, $time);
                                $display("MISO_i = %0b  at %0t", sxtn.miso_i, $time);
                                data_same++;
                                $display("--------------MISO_DATA MATCHED at %0t---------------\n",$time);
                        end
                        else
                        begin
                                $display("PRDATA_o = %0b at %0t", axtn.PRDATA_o, $time);
                                $display("MISO_i = %0b at %0t", sxtn.miso_i, $time);
                                data_not_same++;
                                $display("--------------COMPARE_MISO_DATA MISMATCH at %0t----------------",$time);
                        end
                end
        endtask  

        function void report_phase(uvm_phase phase);
                $display("-----------SCOREBOARD REPORT----------");
                $display("DATA SAME = %0d, DATA MISMATCH = %0d", data_same, data_not_same);
        endfunction


endclass


