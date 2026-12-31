# Obfuscator Benchmark (Antigravity Edition)

Benchmark, analisis arsitektur statis, dan uji decoding untuk **Xfuscator**, **Cephia VM (Cloudfuscator)**, dan **Alfxz Obfuscator** menggunakan metodologi **Umbra** yang dinilai langsung oleh **Antigravity**.

> **Catatan:** Seluruh analisis dan uji decoding dilakukan **secara statis** (tanpa mengeksekusi sample berbahaya/untrusted), ditambah verifikasi kompilasi sintaks Luau (`luau-compile --null`).

---

## Ringkasan Skor Akhir (Antigravity Score)

| Rank | Obfuscator | Engine / Tipe | Ukuran | Luau Compile | Skor Akhir | Grade |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: |
| **1** | **Xfuscator** | Prometheus `Vmify` + `Hardened` (ChaCha + LZSS + Unified CFF + EtM) | `150,596 B` | Pass (`0`) | **89 / 100** | **A** |
| **2** | **Cephia VM (Cloudfuscator)** | Custom ISA Bytecode VM + Binary-Search CFF (No `loadstring`) | `36,064 B` | Pass (`0`) | **64 / 100** | **C+** |
| **3** | **Alfxz Obfuscator (`v19.0/v20.0`)** | 2x Keyless Base85+LCG Packer + AST CFF + ConstantArray | `119,896 B` | Pass (`0`) | **56 / 100** | **C** |

### Breakdown Skor Per Proteksi (0–100)

| Kategori Proteksi | Bobot | Xfuscator | Cephia VM | Alfxz Obfuscator |
| :--- | :---: | :---: | :---: | :---: |
| **VM & Bytecode Isolation** | 25% | **90** | **82** | **20** |
| **Control Flow & Dispatch** | 20% | **92** | **74** | **72** |
| **String & Constant Protection** | 20% | **90** | **42** | **64** |
| **Anti-Tamper & Env Hardening** | 15% | **94** | **68** | **68** |
| **Static Decoding Resistance** | 15% | **92** | **38** | **45** |
| **Size & Runtime Compatibility** | 5% | **76** | **92** | **68** |
| **Weighted Total** | **100%** | **89.0** | **64.0** | **56.0** |

---

## Ringkasan Hasil Test Decoding (Static Deobfuscation)

- **Xfuscator ([xfuscator.lua](samples/xfuscator.lua)):**
  - Fungsi `I5` hanya mendekode **93** string nama API standar Lua (`bit32`, `buffer`, `debug`, `xpcall`, `tamper`, `auth`, dll.).
  - **0% payload user** & **0% string/konstanta user** berhasil didekode secara statis karena payload terkompresi LZSS, terenkripsi Custom ChaCha20 + Base86, dan terikat pada Encrypt-then-MAC + accumulator CFF (`c2[10]`).
- **Cephia VM ([cephia_vm.lua](samples/cephia_vm.lua)):**
  - Seluruh **7** string `ddaN` (Caesar `- 0x3a`), **26** string `iD` (rolling XOR), kontainer bytecode `jFu` (`1,763` byte setelah header `WHU=130519557`, `GnP=130519557`, `Vq=0`), serta **100% dari 71 string/konstanta user** (`'vinzee'`, `'Pedang Kayu'`, `'Potion Kecil'`, `'print'`, `'I298181'`, `'I481649'`, dll.) berhasil **didekode secara statis dalam < 0.1 detik**.
- **Alfxz Obfuscator ([alfxz.lua](samples/alfxz.lua)):**
  - **Layer 1** (`119,896 B`) dan **Layer 2** (`92,738 B`) berhasil **di-unpack 100% secara statis** (`chk_match=True`) hingga menghasilkan **Layer 3** (`70,975 B`).
  - Layer 3 tidak memiliki VM (hanya AST CFF + ConstantArray `588` string + anti-tamper dengan string error plaintext seperti `ALF::AEGIS::ENV_INTRUSION`).

---

## Laporan Detail & Sample

- Laporan perbandingan lengkap: [BENCHMARK.md](BENCHMARK.md)
- Analisis mendalam per obfuscator:
  - [Xfuscator](reports/xfuscator.md)
  - [Cephia VM (Cloudfuscator)](reports/cephia_vm.md)
  - [Alfxz Obfuscator](reports/alfxz.md)
- Raw & unpacked samples: [`samples/`](samples/)
- Skor terstruktur: [`results/summary.json`](results/summary.json)
