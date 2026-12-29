`timescale 1ns/1ns

module tb_program_counter;

    logic       clk;
    logic       rst;
    logic       en;
    logic       jump_en;
    logic [7:0] jump_addr;
    logic [7:0] pc;

    int hata_sayisi = 0;

    program_counter dut (
        .clk       (clk),
        .rst       (rst),
        .en        (en),
        .jump_en   (jump_en),
        .jump_addr (jump_addr),
        .pc        (pc)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task automatic kontrol(input logic [7:0] beklenen, input string aciklama);
        if (pc === beklenen)
            $display("[GECTI] t=%2t ns | rst=%b en=%b jump_en=%b jump_addr=%2d | pc=%2d (beklenen %2d) | %s",
                     $time, rst, en, jump_en, jump_addr, pc, beklenen, aciklama);
        else begin
            hata_sayisi++;
            $display("[HATA ] t=%2t ns | rst=%b en=%b jump_en=%b jump_addr=%2d | pc=%2d (beklenen %2d) | %s",
                     $time, rst, en, jump_en, jump_addr, pc, beklenen, aciklama);
        end
    endtask

    task automatic vurus(input logic [7:0] beklenen, input string aciklama);
        @(posedge clk);
        #1;
        kontrol(beklenen, aciklama);
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_program_counter);

        rst = 1'b1; en = 1'b0; jump_en = 1'b0; jump_addr = 8'd0;
        #2  kontrol(8'd0, "Asenkron reset");
        #10 rst = 1'b0; en = 1'b1;

        vurus(8'd1, "Ardisil artis");
        vurus(8'd2, "Ardisil artis");
        vurus(8'd3, "Ardisil artis");

        @(negedge clk) en = 1'b0;
        vurus(8'd3, "Duraklatma (en=0)");
        vurus(8'd3, "Duraklatma (en=0)");

        @(negedge clk) en = 1'b1; jump_en = 1'b1; jump_addr = 8'd20;
        vurus(8'd20, "Atlama (jump -> 20)");

        @(negedge clk) jump_en = 1'b0;
        vurus(8'd21, "Yeni adresten artis");
        vurus(8'd22, "Yeni adresten artis");

        if (hata_sayisi == 0)
            $display("SONUC: TUM TESTLER BASARILI");
        else
            $display("SONUC: %0d TEST BASARISIZ", hata_sayisi);

        #4 $finish;
    end

endmodule
