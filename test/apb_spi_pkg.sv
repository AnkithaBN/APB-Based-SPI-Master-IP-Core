


package apb_spi_pkg;
        import uvm_pkg::*;
        `include "uvm_macros.svh"

        `include "apb_trans.sv"
        `include "apb_agent_cfg.sv"
        `include "spi_agent_cfg.sv"
        `include "apb_spi_env_cfg.sv"

        `include "apb_driver.sv"
        `include "apb_monitor.sv"
        `include "apb_sequencer.sv"
        `include "apb_agent.sv"
        `include "apb_agent_top.sv"
        `include "apb_seq.sv"
        `include "spi_trans.sv"
        `include "spi_monitor.sv"
        `include "spi_sequencer.sv"
        `include "spi_seq.sv"
        `include "spi_drver.sv"
        `include "spi_agent.sv"
        `include "spi_agent_top.sv"

//      `include "v_sequencer.sv"
//      `include "v_seq.sv"
        `include "scoreboard.sv"
        `include "apb_spi_env.sv"
        `include "apb_spi_test.sv"

endpackage

