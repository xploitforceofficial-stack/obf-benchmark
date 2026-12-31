# Analisis Detail: Cephia VM (Cloudfuscator)

- **Sample:** [samples/cephia_vm.lua](file:///C:/Users/personal/tesdo/obf-benchmark/samples/cephia_vm.lua)
- **Ukuran:** `36,064` bytes (`750` baris)
- **Kompilasi Luau (`luau-compile --null`):** Pass (`exit 0`)
- **Skor Akhir Antigravity:** **64 / 100 (Grade C+)**

## Arsitektur Proteksi
1. **Engine:** Custom ISA Bytecode VM (`CEPHIA VM Protect (ISA) v1.0`), berjalan tanpa `loadstring`.
2. **Bitwise Emulation:** Tabel nibble 4-bit `EFHE` (XOR) dan `fzJA` (AND) + shift/rotate manual.
3. **String & Constant Layer:**
   - `ddaN(lzy)`: Caesar shift `byte - 0x3a`.
   - `iD(lzy)`: rolling XOR `qfB(pa, USl)` dengan seed tetap `(0x5f + 220) % 256`.
   - `jFu`: kontainer `1,769` byte (4 byte pertama `WHU`, diikuti varint panjang `zAsw=1763`, lalu byte terenkripsi stream `jDT` dengan seed awal `2595427988`).
   - `haD`: decoder string pool di dalam loop CFF + opaque predicate `(biaT % p) * ((biaT % p) + 1) % 2`.
4. **VM Interpreter (`aQgB`):** Dispatch hybrid tabel `ZT` + binary-search CFF `PX`, pemetaan opcode lewat `WSf`/`HF`/`rxN`, serta cek integritas `Yyyc` dan `debug.gethook`.

## Hasil Test Decoding
Seluruh lapisan enkripsi string & kontainer berhasil **didekode 100% secara statis** tanpa mengeksekusi Lua:
- **`ddaN` (7 string):** `['string', 'byte', 'char', 'math', 'floor', 'table', 'concat']`
- **`iD` (26 string):** `['string', 'math', 'table', 'os', 'debug', 'byte', 'char', 'ceil', 'concat', 'tonumber', 'select', 'pairs', 'unpack', 'error', 'pcall', 'type', 'clock', 'floor', 'gethook', ...]`
- **Kontainer `jFu`:** `WHU = 130519557`, `GnP = 130519557`, `Vq = 0` — seluruh `71` string & konstanta user pulih utuh (`'vinzee'`, `'Pedang Kayu'`, `'Potion Kecil'`, `'print'`, `' mendapatkan +'`, `' EXP (Total: '`, `'I298181'`, `'I481649'`, dll.).

## Kekurangan & Rekomendasi
- **Enkripsi payload keyless:** karena `ietK` dan `WHU` tertanam langsung di `jFu`, seluruh string pool dan bytecode bisa diekstrak statis dalam `< 0.1` detik.
- **Opaque predicate lemah:** `n*(n+1)%2 == 0` selalu bernilai benar untuk bilangan bulat apa pun sehingga mudah dieliminasi oleh deobfuscator.
- **Plaintext marker:** `"%%nan"`, `"%%inf"`, `"%%-inf"`, `"I481649"`, `"I298181"`, serta komentar header `Engine: CEPHIA VM Protect (ISA)` terlihat jelas.
