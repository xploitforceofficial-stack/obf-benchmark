# Analisis Detail: Xfuscator

- **Sample:** [samples/xfuscator.lua](file:///C:/Users/personal/tesdo/obf-benchmark/samples/xfuscator.lua)
- **Ukuran:** `150,596` bytes (`2` baris)
- **Kompilasi Luau (`luau-compile --null`):** Pass (`exit 0`)
- **Skor Akhir:** **89.0 / 100 (Grade A)**

## Arsitektur Proteksi
1. **Wrapper:** `return(select(1,function(xQ,IZ,IS,Ia,...)` — seluruh parameter dan variabel internal menggunakan identifier acak 2 karakter, tanpa `getfenv`/`_G`/`('').char` di header maupun tail.
2. **Pipeline:** Prometheus `Vmify` + `EncryptStrings` (`HoistVmStrings=true`) + `Hardened.lua`.
3. **Payload Pipeline:** Hybrid 2-byte/3-byte LZSS -> Custom ChaCha20 -> Base86 (`sB`) -> Encrypt-then-MAC (`digest32`) -> 4-slice Data-in-Control-Flow.
4. **CFF & State Coupling:** Satu state machine CFF (`while c2[11]~=0`) dengan binary-search tree dan fungsi transisi `tr()` yang mengikat state `c2[11]` dengan accumulator `c2[10]`.
5. **Proteksi Awal & Akhir:**
   - Awal: validasi argumen `xQ==1` dan `type(IZ)=="number"`, lock environment, verifikasi `[C]` closure lewat `debug.info(..., "s")` pada 9 fungsi inti, serta trap `newproxy(true)` dengan `__tostring` dan `__metatable` terenkripsi.
   - Akhir: verifikasi `c2[11]==0`, `c2[10]==endAcc`, buffer & alphabet sudah `nil`, re-verifikasi `[C]` closure pada 10 fungsi inti, pengecekan `debug.info(fnRef, "s"/"a"/"l")`, `getmetatable(fnRef)==nil`, serta probe `xpcall`.

## Hasil Test Decoding
- **Yang berhasil didekode secara statis:**
  - `93` pemanggilan `I5({...}, key)` (57 string unik), seluruhnya hanya nama API standar Lua/Luau (`bit32`, `buffer`, `debug`, `xpcall`, `tamper`, `auth`, `integrity`, dll.).
- **Yang gagal didekode secara statis:**
  - **100% payload user & konstanta user** di `c2[1]` tetap terkunci karena membutuhkan rekonstruksi penuh accumulator `c2[10]` lintas seluruh state CFF + keystream ChaCha20 + verifikasi MAC.

## Kekurangan & Rekomendasi
- **Ukuran output besar (`150.5 KB`):** `Vmify` + `EncryptStrings` sebelum `Hardened` menggandakan ukuran payload sebelum dikompresi LZSS.
- **Ketergantungan `loadstring`:** outer loader memakai `loadstring`/`load` untuk mengeksekusi bytecode VM hasil dekripsi.
