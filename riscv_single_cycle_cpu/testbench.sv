module testbench;
    logic clk, rst;
    int   errors;

    logic [31:0] pc, instruction, alu_result;
    logic [31:0] x1, x2, x3, x4, x5, x6, x7, ram_addr4;
    logic        reg_write, alu_src, mem_read, mem_write, result_src, branch, zero, pc_src;
    logic [2:0]  alu_control;

    riscv_single_cycle dut (.clk(clk), .rst(rst));

    assign pc          = dut.pc;
    assign instruction = dut.instruction;
    assign alu_result  = dut.alu_result;
    assign reg_write   = dut.reg_write;
    assign alu_src     = dut.alu_src;
    assign mem_read    = dut.mem_read;
    assign mem_write   = dut.mem_write;
    assign result_src  = dut.result_src;
    assign branch      = dut.branch;
    assign zero        = dut.zero;
    assign pc_src      = dut.pc_src;
    assign alu_control = dut.alu_control;
    assign x1          = dut.rf.regs[1];
    assign x2          = dut.rf.regs[2];
    assign x3          = dut.rf.regs[3];
    assign x4          = dut.rf.regs[4];
    assign x5          = dut.rf.regs[5];
    assign x6          = dut.rf.regs[6];
    assign x7          = dut.rf.regs[7];
    assign ram_addr4   = dut.dmem.ram[1];

    always #5 clk = ~clk;

    task check(input string name, input logic [31:0] actual, input logic [31:0] expected);
        if (actual === expected)
            $display("[DOGRU]  %s = %0d", name, actual);
        else begin
            $display("[HATALI] %s = %0d (beklenen %0d)", name, actual, expected);
            errors++;
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        clk    = 0;
        rst    = 1;
        errors = 0;

        #10 rst = 0;

        while (pc <= 32'h20) begin
            #1;
            $display("PC=0x%02h  Komut=%08h  ALU=%0d  RegW=%b MemR=%b MemW=%b Branch=%b Zero=%b",
                     pc, instruction, $signed(alu_result), reg_write, mem_read, mem_write, branch, zero);
            @(negedge clk);
        end

        $display("");
        check("x1", x1, 32'd10);
        check("x2", x2, 32'd6);
        check("x3", x3, 32'd16);
        check("x4", x4, 32'd4);
        check("RAM[adres 4]", ram_addr4, 32'd16);
        check("x5", x5, 32'd16);
        check("x6", x6, 32'd0);
        check("x7", x7, 32'd20);

        if (errors == 0)
            $display("TUM TESTLER BASARILI");
        else
            $display("%0d TEST BASARISIZ", errors);

        $finish;
    end
endmodule
