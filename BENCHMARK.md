# Laporan Benchmark & Analisis Mendalam

Metodologi evaluasi diadaptasi dari **Umbra Benchmark** dengan penilaian statis dan uji dekoding oleh **Antigravity**.

## 1. Perbandingan Arsitektur Teknis

| Aspek | Xfuscator | Cephia VM (Cloudfuscator) | Alfxz Obfuscator |
| :--- | :--- | :--- | :--- |
| **Header** | `-- Protected by XXX` | `Protected by CEPHIA Obfuscator / Engine: CEPHIA VM Protect (ISA)` | `-- Protected by ALFzxzz Protection v19.0 (AEGIS PACK ULTRA)` |
| **Input Sample** | `obfbench.lua` | Script RPG (`vinzee`, `Pedang Kayu`) | `obfbench.lua` |
| **Ukuran Output** | `150,596` bytes (`2` baris) | `36,064` bytes (`750` baris) | `119,896` bytes (`2` baris) |
| **Luau Syntax (`luau-compile --null`)** | Pass (`exit 0`) | Pass (`exit 0`) | Pass (`exit 0`) |
| **Butuh `loadstring`?** | Ya (outer loader) | **Tidak** (eksekusi langsung di ISA VM) | Ya (2x `loadstring` berlapis) |
| **Custom VM** | Prometheus `Vmify` + `Hardened` | Custom ISA VM (`aQgB` + `ZT`) | **Tidak ada** (AST CFF saja) |
| **Kompresi Payload** | Hybrid 2/3-byte LZSS | Tidak ada | Tidak ada |
| **Kriptografi Payload** | Custom ChaCha20 + Base86 + EtM MAC | Keyless CRC32-like stream `jDT` | 2x Base85 + 3-LCG stream |
| **Identifier Style** | 2 huruf acak (`xQ`, `IZ`, `IS`, `c2`) | Campuran (`EFHE`, `fzJA`, `aQgB`) | Polamix `I/l/O/0/1/_` |

---

## 2. Analisis Kekurangan & Kelebihan

### Xfuscator — **89 / 100 (A)**
**Kelebihan:**
- Lapisan kriptografi payload nyata (LZSS + Custom ChaCha20 + Base86 + Encrypt-then-MAC).
- State CFF (`c2[11]`) dan accumulator (`c2[10]`) saling terikat lewat mutasi `tr()`, sehingga tidak bisa di-unpack tanpa mengeksekusi/mensimulasikan seluruh state machine.
- Proteksi awal & akhir sangat lengkap: binding argumen wrapper, lock environment, pengecekan `[C]` closure lewat `debug.info(..., "s")` pre & post-CFF, trap `newproxy(true)`, probe `xpcall`, serta validasi metadata `fnRef` (`"s"`, `"a"`, `"l"`).
- Wrapper awal & akhir bersih (hanya 2-char identifier).

**Kekurangan / Gap:**
- Ukuran file paling besar (`150.5 KB`) karena `Vmify` + `EncryptStrings` dijalankan sebelum `Hardened`.
- Masih bergantung pada `loadstring` / `load` di outer loader (tidak jalan di executor yang memblokir `loadstring`).
- Tabel string API Lua (`I5({...}, k)`) masih bisa didekode statis (meski hanya berisi nama fungsi stdlib Lua, bukan logika user).

### Cephia VM (Cloudfuscator) — **64 / 100 (C+)**
**Kelebihan:**
- **Tanpa `loadstring`**: seluruh bytecode dijalankan langsung oleh interpreter VM (`aQgB`) dengan dispatch hybrid (tabel `ZT` + binary-search CFF `PX`).
- Ukuran sangat ringkas (`36 KB`) dan rapi.
- Memiliki pengecekan integritas prototipe (`Yyyc[2].c[63][2]~=38`, dll.), cek `debug.gethook`, serta anti-tamper `gZY`.

**Kekurangan / Gap:**
- **Kelemahan Kritis (Keyless Static Decode):** Seluruh kontainer bytecode `jFu` dan seluruh `71` string/konstanta (`haD`) bisa didekode 100% secara statis dalam `< 0.1` detik karena seed `ietK = 2595427988` dan `WHU` tertanam langsung di awal `jFu`.
- `ddaN` (Caesar `- 0x3a`) dan `iD` (rolling XOR) langsung membocorkan semua API yang dipakai.
- Opaque predicate `((biaT % p) * ((biaT % p) + 1)) % 2 == 0` adalah tautologi trivial `n*(n+1)%2 == 0`.
- Marker plaintext seperti `"%%nan"`, `"%%inf"`, `"%%-inf"`, `"I481649"`, `"I298181"` masih terlihat.

### Alfxz Obfuscator (`v19.0 / v20.0`) — **56 / 100 (C)**
**Kelebihan:**
- Layer 3 memiliki AST Control Flow Flattening (`II_lI1lO1`) dengan state coupling (`O_O0III0I`, `O_O1I0l10l0I0I`) dan ConstantArray `588` string.
- Memiliki daftar deteksi anti-spy/dumper (`_fl`: `ALFZXZZZ_TAMPERED`, `__DUMP_ENV__`, `__SPY_REMOTE__`, dll.) dan cek metatable `__newindex`.

**Kekurangan / Gap:**
- **Tidak ada Bytecode VM**: setelah Layer 1 & Layer 2 dikupas, kode berjalan langsung sebagai Lua AST yang di-flatten.
- **Layer 1 & Layer 2 keyless**: kedua lapisan Base85 + 3-LCG + environment probe (`table.concat`, `math.sqrt(4)==2`) bisa di-unpack otomatis secara statis dalam `< 0.1` detik hingga memunculkan Layer 3 (`70,975` bytes).
- String error anti-tamper (`ALF::AEGIS::ENV_INTRUSION`, `ALF::AEGIS::MT_HOOK`, `ALF::AEGIS::INTEGRITY`) dan list `_fl` muncul dalam bentuk plaintext di Layer 3.
- Membutuhkan `loadstring` dua kali berturut-turut dan ukuran file besar (`119.8 KB`).
