


class spi_monitor extends uvm_monitor;

        `uvm_component_utils(spi_monitor)
        virtual spi_if.SPI_MON_MP s_vif;
        spi_agent_cfg sa_cfg;
        bit [7:0] ctrl;
        spi_trans xtn;
        bit cpol,cpha,lsbfe;

        uvm_analysis_port#(spi_trans) mp;

        extern function new(string name="spi_monitor",uvm_component parent);
        extern function void build_phase(uvm_phase phase);
        extern function void connect_phase(uvm_phase phase);
        extern task run_phase(uvm_phase phase);
        extern task collect_data();
endclass

function spi_monitor::new(string name="spi_monitor",uvm_component parent);
        super.new(name,parent);
endfunction

function void spi_monitor::build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(spi_agent_cfg)::get(this,"","spi_agent_cfg",sa_cfg))
                `uvm_fatal("spi_mon","failed_fetch_spi_agent_cfg")
        mp=new("mp",this);
        xtn=spi_trans::type_id::create("xtn");
endfunction

function void spi_monitor::connect_phase(uvm_phase phase);
        s_vif=sa_cfg.s_vif;
endfunction

task spi_monitor::run_phase(uvm_phase phase);
        forever
        begin
                collect_data();
        end
endtask

task spi_monitor::collect_data();
        if(!uvm_config_db#(bit[7:0])::get(this,"","bit[7:0]",ctrl))
                `uvm_fatal("uvm_mon","failed to fetch control reg1 bits")

        cpol=ctrl[3];
        cpha=ctrl[2];
        lsbfe=ctrl[0];

        @(s_vif.spi_mon_cb);
        wait(!s_vif.spi_mon_cb.ss_o)
        begin
                if(lsbfe)
                begin
                        for(int i=0;i<=7;i++)
                        begin
                                        if( ((!cpol) && (!cpha))  ||  ((cpol) && (cpha)) )
                                        begin
                                                @(posedge s_vif.spi_mon_cb.sclk_o)
                                                xtn.miso_i[i] = s_vif.spi_mon_cb.miso_i;
                                                xtn.mosi_o[i] = s_vif.spi_mon_cb.mosi_o;
                                                xtn.sclk_o = s_vif.spi_mon_cb.sclk_o;
                                        end
                                        else
                                        begin
                                                @(negedge s_vif.spi_mon_cb.sclk_o)
                                                xtn.miso_i[i] = s_vif.spi_mon_cb.miso_i;
                                                xtn.mosi_o[i] = s_vif.spi_mon_cb.mosi_o;
                                                xtn.sclk_o = s_vif.spi_mon_cb.sclk_o;
                                        end

                        end
                end
                else
                begin
                        for(int i=7;i>=0;i--)
                        begin
                                        if( ((!cpol) && (!cpha))  ||  ((cpol) && (cpha)) )
                                        begin
                                                @(posedge s_vif.spi_mon_cb.sclk_o)
                                                xtn.miso_i[i] = s_vif.spi_mon_cb.miso_i;
                                                xtn.mosi_o[i] = s_vif.spi_mon_cb.mosi_o;
                                                xtn.sclk_o = s_vif.spi_mon_cb.sclk_o;
                                        end
                                        else
                                        begin
                                                @(negedge s_vif.spi_mon_cb.sclk_o)
                                                xtn.miso_i[i] = s_vif.spi_mon_cb.miso_i;
                                                xtn.mosi_o[i] = s_vif.spi_mon_cb.mosi_o;
                                                xtn.sclk_o = s_vif.spi_mon_cb.sclk_o;
                                        end

                        end
                end
        end
        `uvm_info("spi_mon %0s",xtn.sprint,UVM_LOW)
        mp.write(xtn);
endtask

