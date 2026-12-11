


class spi_driver extends uvm_driver#(spi_trans);

        `uvm_component_utils(spi_driver)
        virtual spi_if.SPI_DRV_MP vif;
        spi_agent_cfg sa_cfg;
        bit [7:0] ctrl;
        bit cpol,cpha,lsbfe;
        extern function new(string name="spi_driver",uvm_component parent);
        extern function void build_phase(uvm_phase phase);
        extern function void connect_phase(uvm_phase phase);
        extern task run_phase(uvm_phase phase);
        extern task send_to_dut(spi_trans xtn);
endclass
//constructer
function spi_driver::new(string name="spi_driver",uvm_component parent);
        super.new(name,parent);
endfunction

function void spi_driver::build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(spi_agent_cfg)::get(this,"","spi_agent_cfg",sa_cfg))
                `uvm_fatal("SPI_MON","unable_fetch_spi_agent_cfg")
        //uvm_config_db#(bit [7:0])::set(this,"*","ctrl",ctrl);

        if(!uvm_config_db#(bit [7:0])::get(this," ","bit[7:0]",ctrl))
                `uvm_fatal("SPI_DRV","unable_fetch_control_reg1_bits")

endfunction

function void spi_driver::connect_phase(uvm_phase phase);
        vif=sa_cfg.s_vif;;
endfunction

task spi_driver::run_phase(uvm_phase phase);
        forever
                begin
                        seq_item_port.get_next_item(req);
                        send_to_dut(req);
                        seq_item_port.item_done();
                end
endtask

task spi_driver::send_to_dut(spi_trans xtn);
        cpol=ctrl[3];
        cpha=ctrl[2];
        lsbfe=ctrl[0];

wait(!vif.spi_drv_cb.ss_o)
begin
        if(lsbfe)
        begin
                if((!cpol) &&(!cpha))
                begin
                        vif.spi_drv_cb.miso_i<=xtn.miso_i[0];
                        for(int i=1;i<7;i++)
                        begin
                                @(negedge vif.spi_drv_cb.sclk_o)
                                vif.spi_drv_cb.miso_i<=xtn.miso_i[i];
                        end
                end
                else if((!cpol) &&(cpha))
                begin
                        for(int i=0;i<7;i++)
                        begin
                                @(posedge vif.spi_drv_cb.sclk_o)
                                vif.spi_drv_cb.miso_i<=xtn.miso_i[i];
                        end
                end
                else if((cpol) && (!cpha))
                begin
                        vif.spi_drv_cb.miso_i<=xtn.miso_i[0];
                        for(int i=1;i<7;i++)
                        begin
                                @(posedge vif.spi_drv_cb.sclk_o)
                                vif.spi_drv_cb.miso_i<=xtn.miso_i[i];
                        end
                end
                else if((cpol) && (cpha))
                begin
                        for(int i=0;i<7;i++)
                        begin
                                @(negedge vif.spi_drv_cb.sclk_o)
                                vif.spi_drv_cb.miso_i<=xtn.miso_i[i];
                        end
                end
        end
        else
        begin
                if((!cpol) && (!cpha))
                        begin
                                vif.spi_drv_cb.miso_i <= xtn.miso_i[7];
                                for(int i=6;i>=0;i--)
                                begin
                                        @(negedge vif.spi_drv_cb.sclk_o)
                                        vif.spi_drv_cb.miso_i<= xtn.miso_i[i];
                                end
                        end
                        else if((!cpol) && (cpha))
                        begin
                                for(int i=7;i>=0;i--)
                                begin
                                        @(posedge vif.spi_drv_cb.sclk_o)
                                        vif.spi_drv_cb.miso_i <= xtn.miso_i[i];
                                end
                        end
                        else if((cpol) && (!cpha))
                        begin
                                vif.spi_drv_cb.miso_i <= xtn.miso_i[7];
                                for(int i=6;i>=0;i--)
                                begin
                                        @(posedge vif.spi_drv_cb.sclk_o)
                                        vif.spi_drv_cb.miso_i <= xtn.miso_i[i];
                                end
                        end
                        else if((cpol) && (cpha))
                        begin
                                for(int i=7;i>=0;i--)
                                begin
                                        @(negedge vif.spi_drv_cb.sclk_o)
                                        vif.spi_drv_cb.miso_i<= xtn.miso_i[i];
                                end
                        end
                end

end
        `uvm_info("spi_drv %0s",xtn.sprint,UVM_LOW)
endtask

