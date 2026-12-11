



class apb_seq extends uvm_sequence#(apb_xtn);
        `uvm_object_utils(apb_seq)
        extern function new(string name="apb_seq");

endclass

function apb_seq::new (string name = "apb_seq");
                super.new(name);
endfunction


class reset_seq extends apb_seq;
        `uvm_object_utils(reset_seq)

        bit     [7:0]ctrl;

        extern function new(string name="reset_seq");
        extern task body();
endclass

function reset_seq::new(string name="reset_seq");
                super.new(name);
        endfunction

        task reset_seq::body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");

                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b0; PADDR_i==3'b000;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b0; PADDR_i==3'b001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b0; PADDR_i==3'b010;});
                                finish_item(req);
                                //SR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b0; PADDR_i== 3'b011;});
                                finish_item(req);
                        //      DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b0; PADDR_i== 3'b101;});
                                finish_item(req);



                        end

        endtask




class apb_chap1_cpol1_seqs_lsb extends apb_seq;
        `uvm_object_utils(apb_chap1_cpol1_seqs_lsb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap1_cpol1_seqs_lsb");
        extern task body();
endclass

        function apb_chap1_cpol1_seqs_lsb::new(string name="apb_chap1_cpol1_seqs_lsb");
                super.new(name);
        endfunction

        task apb_chap1_cpol1_seqs_lsb::body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                         
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                        //      req.print();
                        end

        endtask


class apb_chap1_cpol0_seqs_lsb extends apb_seq;
        `uvm_object_utils(apb_chap1_cpol0_seqs_lsb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap1_cpol0_seqs_lsb");
        extern task body();
endclass

        function apb_chap1_cpol0_seqs_lsb::new(string name="apb_chap1_cpol0_seqs_lsb");
                super.new(name);
        endfunction

        task apb_chap1_cpol0_seqs_lsb::body();
//                super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                        //      req.print();
                        end

        endtask


class apb_chap0_cpol1_seqs_lsb extends apb_seq;
        `uvm_object_utils(apb_chap0_cpol1_seqs_lsb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap0_cpol1_seqs_lsb");
        extern task body();
endclass

        function apb_chap0_cpol1_seqs_lsb::new(string name="apb_chap0_cpol1_seqs_lsb");
                super.new(name);
        endfunction

        task apb_chap0_cpol1_seqs_lsb::body();
  //              super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                                //req.print();
                        end

        endtask




class apb_chap0_cpol0_seqs_lsb extends apb_seq;
        `uvm_object_utils(apb_chap0_cpol0_seqs_lsb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap0_cpol0_seqs_lsb");
        extern task body();
endclass

        function apb_chap0_cpol0_seqs_lsb::new(string name="apb_chap0_cpol0_seqs_lsb");
                super.new(name);
        endfunction

        task apb_chap0_cpol0_seqs_lsb::body();
    //            super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                        //      req.print();
                        end

        endtask


//msb high

class apb_chap1_cpol1_seqs_msb extends apb_seq;
        `uvm_object_utils(apb_chap1_cpol1_seqs_msb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap1_cpol1_seqs_msb");
        extern task body();
endclass

        function apb_chap1_cpol1_seqs_msb::new(string name="apb_chap1_cpol1_seqs_msb");
                super.new(name);
        endfunction

        task apb_chap1_cpol1_seqs_msb::body();
      //          super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                        //      req.print();
                        end

        endtask


class apb_chap1_cpol0_seqs_msb extends apb_seq;
        `uvm_object_utils(apb_chap1_cpol0_seqs_msb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap1_cpol0_seqs_msb");
        extern task body();
endclass

        function apb_chap1_cpol0_seqs_msb::new(string name="apb_chap1_cpol0_seqs_msb");
                super.new(name);
        endfunction

        task apb_chap1_cpol0_seqs_msb::body();
        //        super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                        //      req.print();
                        end

        endtask


class apb_chap0_cpol1_seqs_msb extends apb_seq;
        `uvm_object_utils(apb_chap0_cpol1_seqs_msb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap0_cpol1_seqs_msb");
        extern task body();
endclass

        function apb_chap0_cpol1_seqs_msb::new(string name="apb_chap0_cpol1_seqs_msb");
                super.new(name);
        endfunction

        task apb_chap0_cpol1_seqs_msb::body();
          //      super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                                //req.print();
                        end

        endtask



class apb_chap0_cpol0_seqs_msb extends apb_seq;
        `uvm_object_utils(apb_chap0_cpol0_seqs_msb)

        bit     [7:0]ctrl;

        extern function new(string name="apb_chap0_cpol0_seqs_msb");
        extern task body();
endclass

        function apb_chap0_cpol0_seqs_msb::new(string name="apb_chap0_cpol0_seqs_msb");
                super.new(name);
        endfunction

        task apb_chap0_cpol0_seqs_msb::body();
            //    super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==8'b0001_1001;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                                //req.print();
                        end

        endtask

class apb_read_data extends apb_seq;
        `uvm_object_utils(apb_read_data)

        bit [7:0]ctrl;

        extern function new (string name= "apb_read_data");
        extern task body();
endclass
        function apb_read_data::new(string name ="apb_read_data");
                super.new(name);
        endfunction

        task apb_read_data::body();
              //  super.body();
                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config-db")
        repeat(1)
                begin
                        req=apb_xtn::type_id::create("req");

                        start_item(req);
                        assert(req.randomize()with {PRESET_n ==1'b1; PWRITE_i== 1'b0; PADDR_i== 3'b011;});
                        finish_item(req);

                        start_item(req);
                        assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b0; PADDR_i== 3'b101;});
                        finish_item(req);
                //      req.print();
                end
        endtask


class low_power_mode extends apb_seq;
        `uvm_object_utils(low_power_mode)

        bit     [7:0]ctrl;
      bit     [7:0]ctrl2;
        extern function new(string name="low_power_mode");
        extern task body();
endclass

        function low_power_mode::new(string name="low_power_mode");
                super.new(name);
        endfunction

        task low_power_mode::body();
               // super.body();

                if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl))
                        `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

              if(!uvm_config_db #(bit[7:0])::get(null,get_full_name(),"bit[7:0]",ctrl2))  
                      `uvm_fatal(get_type_name(),"cannot get() from uvm_config_db")

                repeat(1)
                        begin
                                req=apb_xtn::type_id::create("req");
                                //CR1
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b000;PWDATA_i==ctrl;});
                                finish_item(req);
                                //CR2
                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b001;PWDATA_i==ctrl2;});
                                finish_item(req);
                                //BR

                                start_item(req);
                                assert(req.randomize()with { PRESET_n==1'b1; PWRITE_i==1'b1; PADDR_i==3'b010;PWDATA_i==8'b0001_0001;});
                                finish_item(req);
                                //DR
                                start_item(req);
                                assert(req.randomize() with {PRESET_n ==1'b1; PWRITE_i == 1'b1; PADDR_i== 3'b101;});
                                finish_item(req);
                                //req.print();
                        end

        endtask

