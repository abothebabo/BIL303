# 32-Bit RISC-V (RV32I) Tek Çevrimli İşlemci

BIL303 Dönem Sonu Projesi. SystemVerilog ile tasarlanmış, EDA Playground üzerinde simüle edilen tek çevrimli işlemci.

## EDA Playground Bağlantısı

https://www.edaplayground.com/x/HU9M

## Dosyalar

| Dosya | İçerik |
|---|---|
| design.sv | 7 modül, data_memory ve üst modül riscv_single_cycle |
| testbench.sv | Saat, reset, sonuç kontrolü ve dalga formu kaydı |
| program.mem | 9 komutluk doğrulama programı (hex) |

## Desteklenen Komutlar

add, sub, and, or, addi, lw, sw, beq

## Çalıştırma

EDA Playground: Icarus Verilog 12.0 seçilir, "Open EPWave after run" işaretlenir ve Run tuşuna basılır.

Yerelde:

```
iverilog -g2012 design.sv testbench.sv -o sim
vvp sim
```

`$readmemh ... Not enough words` uyarısı beklenen bir durumdur: ROM 256 kelimedir, program 9 kelimedir. Kalan adresler NOP ile doldurulur.

## Beklenen Sonuçlar

x1=10, x2=6, x3=16, x4=4, RAM[adres 4]=16, x5=16, x6=0 (komut atlanır), x7=20
