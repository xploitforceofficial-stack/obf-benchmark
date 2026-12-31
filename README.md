# Obfuscator Benchmark

Benchmark, analisis arsitektur statis, dan uji deobfuscation/decoding untuk **Xfuscator**, **Cephia VM (Cloudfuscator)**, dan **Alfxz Obfuscator (`v19.0 / v20.0`)** menggunakan metodologi **Umbra Benchmark**.

> **Metodologi:** Seluruh evaluasi dilakukan **secara statis** (inspeksi AST/struktur, pelacakan kriptografi, dan uji dekoding payload tanpa mengeksekusi sample) serta verifikasi kompilasi sintaks Luau (`luau-compile --null`).

---

## Ringkasan Skor Akhir

| Rank | Obfuscator | Arsitektur / Engine | Ukuran | Baris | Luau Compile | Skor Akhir | Grade |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **1** | **Xfuscator** | Prometheus `Vmify` + `Hardened` (LZSS + ChaCha20 + Base86 + EtM + Unified CFF) | `150,596 B` | `2` | Pass (`0`) | **89.0 / 100** | **A** |
| **2** | **Cephia VM (Cloudfuscator)** | Custom ISA Bytecode VM + Binary-Search CFF (Tanpa `loadstring`) | `36,064 B` | `750` | Pass (`0`) | **64.0 / 100** | **C+** |
| **3** | **Alfxz Obfuscator (`v19.0/v20.0`)** | 2x Keyless Base85+LCG Packer + AST CFF + ConstantArray | `119,896 B` | `2` | Pass (`0`) | **56.0 / 100** | **C** |

---

## Breakdown Skor Per Kategori Proteksi (0–100)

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

## Matriks Fitur Keamanan

| Fitur Proteksi | Xfuscator | Cephia VM | Alfxz Obfuscator |
| :--- | :---: | :---: | :---: |
| **Custom Bytecode VM** | Ya (`Vmify` + `Hardened`) | Ya (`aQgB` ISA VM) | Tidak (AST CFF saja) |
| **Tanpa `loadstring` / `load`** | Tidak (outer loader) | **Ya (Eksekusi langsung)** | Tidak (2x `loadstring`) |
| **Kompresi Payload** | Hybrid 2/3-byte LZSS | Tidak | Tidak |
| **Enkripsi Payload Terikat State** | Custom ChaCha20 + `c2[10]` | Tidak (keyless CRC stream) | Tidak (2x keyless Base85+LCG) |
| **Authenticated Payload (MAC)** | Encrypt-then-MAC (`digest32`) | Checksum `GnP == WHU` (keyless) | Checksum `sum % 65536` |
| **Control Flow Flattening** | Unified CFF + Binary-Search | Binary-Search CFF (`PX`) + `haD` | AST CFF (`II_lI1lO1`) |
| **Anti-Hook / `[C]` Closure Check** | Pre & Post-CFF (`debug.info`) | `gZY` + `debug.gethook` | Cek metatable `__newindex` |
| **Static Payload Recovery** | **Gagal (0% user data)** | **Tembus 100% (71 strings)** | **Tembus Layer 1 & 2 -> Layer 3** |

---

## Navigasi Laporan & Sample

- **Laporan Komparasi Lengkap:** [BENCHMARK.md](BENCHMARK.md)
- **Analisis Per Obfuscator:**
  - [Xfuscator](reports/xfuscator.md)
  - [Cephia VM (Cloudfuscator)](reports/cephia_vm.md)
  - [Alfxz Obfuscator](reports/alfxz.md)
- **Sample & Hasil Unpack:** [`samples/`](samples/)
- **Data Skor JSON:** [`results/summary.json`](results/summary.json)
