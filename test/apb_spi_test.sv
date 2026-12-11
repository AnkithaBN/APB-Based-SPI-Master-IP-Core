


class apb_spi_test extends uvm_test;
        `uvm_component_utils(apb_spi_test)
       
        function new(string name = "apb_spi_test",uvm_component parent);
                super.new(name,parent);

        endfunction

        apb_spi_env     envh;
        apb_spi_env_cfg env_cfgh;
        apb_agent_cfg apb_cfgh[];
        spi_agent_cfg spi_cfgh[];
        int has_apb = 1;
        int has_spi = 1;
        int no_of_apb =1;
        int no_of_spi =1;
        int has_sb=1;


        function void build_phase(uvm_phase phase);
                super.build_phase(phase);

                env_cfgh = apb_spi_env_cfg :: type_id :: create("env_cfgh");

                env_cfgh.has_apb = has_apb;
                env_cfgh.has_spi = has_spi;
                env_cfgh.no_of_apb = no_of_apb;
                env_cfgh.no_of_spi = no_of_spi;
                env_cfgh.has_sb=has_sb;

                apb_cfgh = new[no_of_apb];
                spi_cfgh = new[no_of_spi];

                env_cfgh.apb_cfgh = new[no_of_apb];
                env_cfgh.spi_cfgh = new[no_of_spi];



                foreach (apb_cfgh[i])
                begin
                        apb_cfgh[i]=apb_agent_cfg::type_id::create($sformatf("apb_cfgh[%0d]",i),this);
                        if(!uvm_config_db #(virtual apb_if)::get(this,"","apbif",apb_cfgh[i].a_vif))
                                `uvm_fatal(get_full_name,"apb_if get error in test set it in top")
                        apb_cfgh[i].is_active=UVM_ACTIVE;
                        env_cfgh.apb_cfgh[i]=apb_cfgh[i];


                end
                foreach (spi_cfgh[i])
                begin
                        spi_cfgh[i]=spi_agent_cfg::type_id::create($sformatf("spi_cfgh[%0d]",i),this);
                        if(!uvm_config_db #(virtual spi_if)::get(this,"","spiif",spi_cfgh[i].s_vif))
                                `uvm_fatal(get_full_name,"spi_if get error in test set it in top")
                        spi_cfgh[i].is_active=UVM_ACTIVE;
                        env_cfgh.spi_cfgh[i]=spi_cfgh[i];

                end

        uvm_config_db #(apb_spi_env_cfg) :: set (this,"*","apb_spi_env_cfg",env_cfgh);
        envh = apb_spi_env :: type_id :: create("envh",this);


                endfunction

        function void end_of_elaboration_phase(uvm_phase phase);
                uvm_top.print_topology;
        endfunction
endclass




class reset_test extends apb_spi_test;
        `uvm_component_utils(reset_test)

        reset_seq rst_seq;
//      spi_seqs spi_seq1;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b0000_0000;

        function new (string name = "reset_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);

                rst_seq = reset_seq::type_id::create("rst_seq");
                //spi_seq1 = spi_seqs::type_id::create("spi_seq1");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
               
             `uvm_info(get_type_name(),"reset test case\n",UVM_LOW)

                        rst_seq.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask 

endclass





//condition:1

class apb_test1_chap1_cpol1_seqs_lsb extends apb_spi_test;
        `uvm_component_utils(apb_test1_chap1_cpol1_seqs_lsb)

        apb_chap1_cpol1_seqs_lsb apb_seq1;
        spi_seqs spi_seq1;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_1111;

        function new (string name = "apb_test1_chap1_cpol1_seq_lsb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);

                apb_seq1 = apb_chap1_cpol1_seqs_lsb::type_id::create("apb_seq1");
                spi_seq1 = spi_seqs::type_id::create("spi_seq1");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
           
             `uvm_info(get_type_name(),"cpha1 cpol1 lsb\n",UVM_LOW)

                        apb_seq1.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq1.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:2

class apb_test2_chap1_cpol0_seqs_lsb extends apb_spi_test;
        `uvm_component_utils(apb_test2_chap1_cpol0_seqs_lsb)

        apb_chap1_cpol0_seqs_lsb apb_seq2;
        spi_seqs spi_seq2;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_0111;

        function new (string name = "apb_test1_chap1_cpol0_seq_lsb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq2 = apb_chap1_cpol0_seqs_lsb::type_id::create("apb_seq2");
                spi_seq2 = spi_seqs::type_id::create("spi_seq2");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
             
             `uvm_info(get_type_name(),"cpha1 cpol0 lsb\n",UVM_LOW)
                        apb_seq2.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq2.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:3

class apb_test3_chap0_cpol1_seqs_lsb extends apb_spi_test;
        `uvm_component_utils(apb_test3_chap0_cpol1_seqs_lsb)

        apb_chap0_cpol1_seqs_lsb apb_seq3;
        spi_seqs spi_seq3;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_1011;

        function new (string name = "apb_test3_chap0_cpol1_seqs_lsb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq3 = apb_chap0_cpol1_seqs_lsb::type_id::create("apb_seq3");
                spi_seq3 = spi_seqs::type_id::create("spi_seq3");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
                   
             `uvm_info(get_type_name(),"cpha0 cpol1 lsb\n",UVM_LOW)
                        apb_seq3.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq3.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:4

class apb_test4_chap0_cpol0_seqs_lsb extends apb_spi_test;
        `uvm_component_utils(apb_test4_chap0_cpol0_seqs_lsb)

        apb_chap0_cpol0_seqs_lsb apb_seq4;
        spi_seqs spi_seq4;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_0011;

        function new (string name = "apb_test1_chap0_cpol0_seq_lsb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq4 = apb_chap0_cpol0_seqs_lsb::type_id::create("apb_seq4");
                spi_seq4 = spi_seqs::type_id::create("spi_seq4");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
           
             `uvm_info(get_type_name(),"cpha0 cpol0 lsb\n",UVM_LOW)
        //      fork
                        apb_seq4.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq4.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
        //      join
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition 5


class apb_test1_chap1_cpol1_seqs_msb extends apb_spi_test;
        `uvm_component_utils(apb_test1_chap1_cpol1_seqs_msb)

        apb_chap1_cpol1_seqs_msb apb_seq1;
        spi_seqs spi_seq1;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_1110;

        function new (string name = "apb_test1_chap1_cpol1_seq_msb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);

                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);

                apb_seq1 = apb_chap1_cpol1_seqs_msb::type_id::create("apb_seq1");
                spi_seq1 = spi_seqs::type_id::create("spi_seq1");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
               
             `uvm_info(get_type_name(),"cpha1 cpol1 msb\n",UVM_LOW)
        //      fork
                        apb_seq1.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq1.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
        //      join
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:6

class apb_test2_chap1_cpol0_seqs_msb extends apb_spi_test;
        `uvm_component_utils(apb_test2_chap1_cpol0_seqs_msb)

        apb_chap1_cpol0_seqs_msb apb_seq2;
        spi_seqs spi_seq2;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_0110;

        function new (string name = "apb_test1_chap1_cpol0_seq_msb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq2 = apb_chap1_cpol0_seqs_msb::type_id::create("apb_seq2");
                spi_seq2 = spi_seqs::type_id::create("spi_seq2");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
          
             `uvm_info(get_type_name(),"cpha1 cpol0 msb\n",UVM_LOW)
                        apb_seq2.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq2.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:7

class apb_test3_chap0_cpol1_seqs_msb extends apb_spi_test;
        `uvm_component_utils(apb_test3_chap0_cpol1_seqs_msb)

        apb_chap0_cpol1_seqs_msb apb_seq3;
        spi_seqs spi_seq3;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_1010;

        function new (string name = "apb_test3_chap0_cpol1_seq_msb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq3 = apb_chap0_cpol1_seqs_msb::type_id::create("apb_seq3");
                spi_seq3 = spi_seqs::type_id::create("spi_seq3");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
   
             `uvm_info(get_type_name(),"cpha0 cpol1 msb\n",UVM_LOW)
        //      fork
                        apb_seq3.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq3.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
        //      join
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


//condition:8

class apb_test4_chap0_cpol0_seqs_msb extends apb_spi_test;
        `uvm_component_utils(apb_test4_chap0_cpol0_seqs_msb)

        apb_chap0_cpol0_seqs_msb apb_seq4;
        spi_seqs spi_seq4;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b1111_0010;

        function new (string name = "apb_test1_chap0_cpol0_seq_msb",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                apb_seq4 = apb_chap0_cpol0_seqs_msb::type_id::create("apb_seq4");
                spi_seq4 = spi_seqs::type_id::create("spi_seq4");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
          
             `uvm_info(get_type_name(),"cpha0 cpol0 msb\n",UVM_LOW)
        //      fork
                        apb_seq4.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        spi_seq4.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
        //      join
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


class apb_test_low_power extends apb_spi_test;
        `uvm_component_utils(apb_test_low_power)

        low_power_mode apb_seq;
        spi_seqs spi_seq;

        apb_read_data apb_r_d;
        bit [7:0]ctrl=8'b0001_0000;  //old: 1001_0000  new:0100_0000
        bit [7:0]ctrl2=8'b0000_0010;  //commented this one before

        function new (string name = "apb_test_low_power",uvm_component parent);
                super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
                super.build_phase(phase);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl);
                uvm_config_db #(bit[7:0])::set(this,"*","bit[7:0]",ctrl2);  //commented this one before


                apb_seq = low_power_mode::type_id::create("apb_seq");
                //spi_seq = spi_seqs::type_id::create("spi_seq");
                apb_r_d = apb_read_data::type_id::create("apb_r_d");



        endfunction

        task run_phase(uvm_phase phase);

                phase.raise_objection(this);
             `uvm_info(get_type_name(),"LOW POWER TESTCASE\n",UVM_LOW)
        //      fork
                        apb_seq.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                        //spi_seq.start(envh.spi_toph.spi_agenth[0].spi_seqrh);
        //      join
                #1000;

                apb_r_d.start(envh.apb_toph.apb_agenth[0].apb_seqrh);
                #1000;
                phase.drop_objection(this);

        endtask
endclass


