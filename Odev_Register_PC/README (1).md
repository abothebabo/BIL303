# 10. Hafta Laboratuvar Ödevi: 8-Bit Register ve Program Sayacı

## Dosyalar
| Dosya | İçerik |
|---|---|
| `design.sv` | `register_8bit` ve `program_counter` modülleri |
| `testbench.sv` | Kendi kendini denetleyen test senaryosu |
| `konsol_ciktisi.txt` | Simülasyon konsol çıktısı |
| `epwave.png` | EPWave zamanlama diyagramı |

## Tasarım
- `register_8bit`: asenkron sıfırlamalı, yazma yetkili 8-bit yazmaç (`always_ff`, `<=`).
- `program_counter`: `pc_next = jump_en ? jump_addr : pc + 8'd1` (`assign`), durum `register_8bit` örneğinde saklanır.
- `en = 0` iken `jump_en = 1` olsa da atlama gerçekleşmez, `pc` korunur.

## Çalıştırma (EDA Playground)
1. Dil: SystemVerilog/Verilog, simülatör: Icarus Verilog.
2. "Open EPWave after run" seçeneğini işaretleyip **Run** düğmesine basın.
