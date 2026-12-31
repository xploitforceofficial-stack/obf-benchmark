# Laporan Benchmark & Analisis Mendalam

Evaluasi dilakukan secara statis menggunakan rubrik **Umbra Benchmark** (6 sumbu penilaian berbobot) ditambah uji kompilasi sintaks (`luau-compile --null`) dan uji deobfuscation/decoding statis pada masing-masing sample.

---

## 1. Rubrik & Formula Penilaian

Skor akhir dihitung dari rata-rata tertimbang 6 kategori proteksi:

$$\text{Score} = 0.25\,S_{\text{VM}} + 0.20\,S_{\text{CFF}} + 0.20\,S_{\text{Str}} + 0.15\,S_{\text{AT}} + 0.15\,S_{\text{Dec}} + 0.05\,S_{\text{Comp}}$$

| Kode | Kategori | Bobot | Kriteria Penilaian |
| :---: | :--- | :---: | :--- |
| $S_{\text{VM}}$ | **VM & Bytecode Isolation** | 25% | Ada tidaknya custom VM/ISA, isolasi register, virtualisasi nested, dan ketahanan terhadap AST recovery. |
| $S_{\text{CFF}}$ | **Control Flow & Dispatch** | 20% | Kedalaman CFF, binary-search vs flat switch, coupling state ke accumulator, dan kekuatan opaque predicate. |
| $S_{\text{Str}}$ | **String & Constant Protection** | 20% | Enkripsi string & konstanta user, ada tidaknya plaintext marker/stdlib leak, dan pemisahan kunci. |
| $S_{\text{AT}}$ | **Anti-Tamper & Env Hardening** | 15% | Verifikasi `[C]` closure, lock environment, anti-hook/spy, validasi integritas payload (MAC/digest), dan proteksi awal/akhir. |
| $S_{\text{Dec}}$ | **Static Decoding Resistance** | 15% | Persentase payload, bytecode, dan string user yang **gagal** diekstrak melalui dekoder statis tanpa runtime penuh. |
| $S_{\text{Comp}}$ | **Size & Runtime Compatibility** | 5% | Efisiensi ukuran output, validitas sintaks Luau, serta dukungan executor tanpa `loadstring`. |

---

## 2. Profil Teknis & Metrik Sample

| Metrik | Xfuscator | Cephia VM (Cloudfuscator) | Alfxz Obfuscator |
| :--- | :--- | :--- | :--- |
| **File Sample** | `samples/xfuscator.lua` | `samples/cephia_vm.lua` | `samples/alfxz.lua` |
| **Header** | `-- Protected by XXX` | `Protected by CEPHIA Obfuscator / Engine: CEPHIA VM Protect (ISA) v1.0` | `-- Protected by ALFzxzz Protection v19.0 (AEGIS PACK ULTRA)` |
| **Input Asli** | `obfbench.lua` (`10,051 B`) | Script RPG (`vinzee`, `Pedang Kayu`) | `obfbench.lua` (`10,051 B`) |
| **Ukuran Output** | `150,596` bytes (`2` baris) | `36,064` bytes (`750` baris) | `119,896` bytes (`2` baris) |
| **Ekspansi Ukuran** | `14.98x` vs `obfbench.lua` | — | `11.93x` vs `obfbench.lua` |
| **Luau Compile (`--null`)** | Pass (`exit 0`) | Pass (`exit 0`) | Pass (`exit 0`) |
| **Butuh `loadstring`?** | Ya (outer loader) | **Tidak** (eksekusi langsung di ISA VM) | Ya (2x `loadstring` berantai) |
| **Identifier Style** | 2 karakter acak (`xQ`, `IZ`, `IS`, `c2`) | Campuran (`EFHE`, `fzJA`, `aQgB`, `WSf`) | Polamix `I/l/O/0/1/_` (`l1I110IOOI`) |

---

## 3. Hasil Test Decoding & Deobfuscation Statis

### A. Xfuscator (`samples/xfuscator.lua`) — **92 / 100 Decode Resistance**
- **Yang berhasil didekode statis:**
  - Fungsi XOR `I5({...}, key)` dipanggil sebanyak **93 kali** (menghasilkan **57 string unik**).
  - Seluruh string yang pulih dari `I5` **hanya nama API/properti standar Lua/Luau** (`bit32`, `buffer`, `debug`, `xpcall`, `rawequal`, `loadstring`, `newproxy`, `getmetatable`, `__tostring`, `__metatable`, `tamper`, `auth`, `integrity`, `return 6188`).
- **Yang gagal didekode statis:**
  - **0% string user**, **0% konstanta user**, dan **0% bytecode VM** berhasil didekode.
  - Payload utama di `c2[1]` dipecah menjadi 4 fragmen (*Data-in-Control-Flow*), di-encode Base86 (`sB`), dienkripsi Custom ChaCha20, diautentikasi dengan Encrypt-then-MAC (`digest32`), dan dikompresi hybrid 2/3-byte LZSS.
  - Kunci dekripsi (`c2[10]`) bermutasi dinamis di setiap transisi state `tr(_0, Zk)` pada state machine CFF `while c2[11]~=0`, sehingga dekoder statis sederhana tidak bisa menurunkan keystream tanpa mengeksekusi atau mensimulasikan seluruh state machine CFF + ChaCha20.

### B. Cephia VM / Cloudfuscator (`samples/cephia_vm.lua`) — **38 / 100 Decode Resistance**
- **Yang berhasil didekode statis (< 0.1 detik):**
  1. **`ddaN({...})` (Caesar `- 0x3a`):** **7 / 7 string (100%)** pulih: `['string', 'byte', 'char', 'math', 'floor', 'table', 'concat']`.
  2. **`iD("...")` (Rolling XOR dengan seed tetap `(0x5f + 220) % 256`):** **26 / 26 string (100%)** pulih: `['string', 'math', 'table', 'os', 'debug', 'byte', 'char', 'ceil', 'concat', 'tonumber', 'select', 'pairs', 'unpack', 'error', 'pcall', 'type', 'clock', 'floor', 'gethook', ...]`.
  3. **Kontainer `jFu` (`1,769` byte):** 4 byte awal adalah `WHU = 130519557`, diikuti varint panjang `zAsw = 1763`. Dengan mensimulasikan stream `jDT` (tabel `FbRd` CRC32-like + seed hardcoded `ietK = 2595427988`), seluruh `1,763` byte `mBF` terdekripsi dengan checksum `GnP = 130519557 == WHU` (`Vq = 0`).
  4. **String Pool `haD`:** **71 / 71 string & konstanta user (100%)** pulih dalam bentuk plaintext, termasuk `'vinzee'`, `'Pedang Kayu'`, `'Potion Kecil'`, `' mendapatkan +'`, `' EXP (Total: '`, `'print'`, `'I298181'`, `'I481649'`.
- **Yang masih bertahan:**
  - Pemetaan opcode ISA VM (`WSf`, `HF`, `rxN`) dan handler table `ZT` / binary-search tree `PX` tetap membutuhkan lifting VM untuk merekonstruksi source Lua penuh, meskipun seluruh data & string sudah terbongkar.

### C. Alfxz Obfuscator (`samples/alfxz.lua`) — **45 / 100 Decode Resistance**
- **Yang berhasil di-unpack statis (< 0.1 detik):**
  1. **Layer 1 -> Layer 2:** Argumen tail (`8 + 8` byte kunci + `57,961 + 57,962` byte Base85) didekode dengan alphabet `Jd-B0j...` dan 3-LCG stream cipher (`chk = 59032`), menghasilkan **`alfxz_layer2.lua` (`92,738` bytes)** ber-header `ALF17|`.
  2. **Layer 2 -> Layer 3:** Packer kedua yang identik (`8 + 8` byte kunci + `29,576 + 29,576 + 29,575` byte Base85, `chk = 6153`) didekode kembali secara statis, menghasilkan **`alfxz_layer3.lua` (`70,975` bytes)** ber-header `ALF17|`.
- **Kondisi Layer 3 setelah di-unpack:**
  - Layer 3 **tidak memiliki VM** — langsung berupa kode Lua AST yang di-flatten dengan `if II_lI1lO1 <= ...` + tabel `_OO11lIO101Oll` berisi **588** string terenkripsi Base85.
  - Seluruh daftar anti-spy `_fl` (`ALFZXZZZ_TAMPERED`, `__DUMP_ENV__`, `__SPY_REMOTE__`, `__HOOK_FUNC__`, dll.) dan pesan error (`ALF::AEGIS::ENV_INTRUSION`, `ALF::AEGIS::MT_HOOK`, `ALF::AEGIS::INTEGRITY`) langsung terbaca plaintext di Layer 3.

---

## 4. Analisis Kelebihan, Kekurangan & Rekomendasi Perbaikan

### 1. Xfuscator — **89.0 / 100 (Grade A)**
- **Kelebihan:** Enkripsi payload berlapis nyata (LZSS + Custom ChaCha20 + Base86 + Encrypt-then-MAC), state CFF terikat accumulator `c2[10]`, proteksi awal & akhir komprehensif (`[C]` closure check pre/post-CFF, `newproxy` trap, `xpcall` probe, `debug.info` `"s"/"a"/"l"`), serta wrapper 2-char bersih tanpa bocoran `getfenv`/`_G`/`('').char`.
- **Kekurangan:** Ukuran file cukup besar (`150.5 KB`) karena `Vmify` + `EncryptStrings` dijalankan sebelum `Hardened`; bergantung pada `loadstring`.
- **Rekomendasi:** Sediakan mode *Direct-Hardened* opsional tanpa `Vmify` ganda untuk skrip besar agar ukuran output lebih ramping, atau bangun interpreter tanpa `loadstring` jika targetnya executor yang memblokir `loadstring`.

### 2. Cephia VM (Cloudfuscator) — **64.0 / 100 (Grade C+)**
- **Kelebihan:** Eksekusi 100% mandiri di Custom ISA VM **tanpa `loadstring`**, ukuran sangat efisien (`36 KB`), memiliki cek integritas prototipe (`Yyyc`) dan cek `debug.gethook`.
- **Kekurangan:** Enkripsi `jFu`, `ddaN`, `iD`, dan `haD` seluruhnya **keyless** sehingga 100% string & konstanta bocor secara statis; opaque predicate `n*(n+1)%2 == 0` mudah dipangkas; marker `"%%nan"`, `"%%inf"`, `"%%-inf"`, `"I481649"`, `"I298181"`, dan komentar header `CEPHIA VM Protect` masih plaintext.
- **Rekomendasi:**
  1. Ikatkan seed `ietK` dan kunci `haD` pada state CFF/environment dinamis (bukan konstanta literal di `jFu`).
  2. Hapus header komentar identitas engine & plaintext marker (`%%nan`, `I481649`).
  3. Ganti opaque predicate `n*(n+1)%2 == 0` dengan predikat non-trivial yang terikat ke state VM.

### 3. Alfxz Obfuscator (`v19.0 / v20.0`) — **56.0 / 100 (Grade C)**
- **Kelebihan:** AST CFF di Layer 3 cukup rapat dengan state-coupled `O_O0III0I`, memiliki 588 entri ConstantArray, serta deteksi anti-spy/metatable hook.
- **Kekurangan:** Tidak memiliki VM bytecode; Layer 1 & Layer 2 hanyalah packer keyless identik yang mudah dikupas; string `_fl` dan `ALF::AEGIS::*` plaintext di Layer 3; memanggil `loadstring` 2 kali dan ukuran membengkak (`119.8 KB`).
- **Rekomendasi:**
  1. Tambahkan **Custom Bytecode VM** di Layer 3 (menggantikan eksekusi AST langsung).
  2. Hapus packer ganda yang berulang — cukup satu loader kuat yang langsung terikat ke VM.
  3. Enkripsi seluruh flag `_fl` dan pesan error `ALF::AEGIS::*`.
