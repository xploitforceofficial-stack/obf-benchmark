# Analisis Detail: Alfxz Obfuscator (`v19.0 / v20.0`)

- **Sample:** [samples/alfxz.lua](file:///C:/Users/personal/tesdo/obf-benchmark/samples/alfxz.lua)
- **Ukuran:** `119,896` bytes (`2` baris)
- **Kompilasi Luau (`luau-compile --null`):** Pass (`exit 0`)
- **Skor Akhir Antigravity:** **56 / 100 (Grade C)**

## Arsitektur Proteksi
1. **Layer 1 (`119,896` B) & Layer 2 (`92,738` B):**
   - Dua lapisan identik *AEGIS PACK ULTRA*: custom Base85 alphabet (`Jd-B0j...`), 10 pengecekan environment (`table.concat`, `type(string)=="table"`, `math.sqrt(4)==2`, dll.) untuk membentuk offset `l1I110IOOI`, checksum `sum % 65536`, dan 3-LCG stream cipher, lalu dieksekusi lewat `loadstring`.
2. **Layer 3 (`70,975` B, hasil unpack):**
   - **AST Control Flow Flattening** (`if II_lI1lO1<=...`) dengan mutasi state `O_O0III0I` dan `O_O1I0l10l0I0I`.
   - **ConstantArray (`_OO11lIO101Oll`):** `588` string terenkripsi Base85 + kunci indeks.
   - **Anti-Tamper:** Daftar global spy `_fl` (`ALFZXZZZ_TAMPERED`, `__DUMP_ENV__`, `__SPY_REMOTE__`, dll.), cek metatable `__newindex`, dan loop integritas aritmetika.

## Hasil Test Decoding
- **Layer 1 -> Layer 2:** Berhasil di-unpack **100% secara statis** (`chk=59032`, `92,738` bytes, header `ALF17|`).
- **Layer 2 -> Layer 3:** Berhasil di-unpack **100% secara statis** (`chk=6153`, `70,981` bytes -> `70,975` bytes kode Lua).
- Setelah Layer 3 terbuka, seluruh struktur CFF, tabel `_OO11lIO101Oll` (588 entri), daftar blocklist `_fl`, dan pesan error (`ALF::AEGIS::ENV_INTRUSION`, `ALF::AEGIS::MT_HOOK`, `ALF::AEGIS::INTEGRITY`) langsung terbaca.

## Kekurangan & Rekomendasi
- **Tidak ada VM:** Tanpa VM bytecode, seluruh logika script tetap berada di level AST Lua yang hanya di-flatten.
- **Packer luar keyless:** Dua lapisan terluar bisa dikupas otomatis tanpa menjalankan script.
- **String anti-tamper plaintext:** Semua nama flag `_fl` dan string error `ALF::AEGIS::*` tidak terenkripsi di Layer 3.
- **Overhead ukuran & `loadstring`:** `119.8 KB` dengan dua kali pemanggilan `loadstring`.
