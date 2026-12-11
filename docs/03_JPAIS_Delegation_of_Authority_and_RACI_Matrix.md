# JPAIS DELEGATION OF AUTHORITY AND RACI MATRIX
**Sistem:** JPAIS Interdepartmental Governance Intelligence System (JIGIS) v2.0  
**Dokumen:** JIGIS-AUTH-03 | **Status:** Draf Desain untuk Persetujuan Pimpinan  

---

## 1. Prinsip Pemisahan Fungsi (*Segregation of Duties*)

Untuk mencegah konflik kepentingan, manipulasi anggaran, dan pengeluaran tanpa otorisasi, JPAIS memisahkan secara tegas empat fungsi inti:
1. **Pengusul (*Initiator / Proposer*):** Divisi yang mengidentifikasi kebutuhan program dan mengajukan permintaan sumber daya.
2. **Pemeriksa (*Reviewer / Verifier*):** Divisi yang menguji kelayakan teknis (DIV-05), proses (DIV-02), kewajaran biaya (DIV-03), kepatuhan hukum (DIV-04), dan risiko (DIV-10).
3. **Pemberi Persetujuan (*Approver*):** Pejabat manusia berwenang yang mengambil keputusan formal atas proposal atau pencairan.
4. **Pelaksana Pembayaran / Pengeluaran (*Executor / Disburser*):** Pihak yang mengeksekusi pengadaan (DIV-08) dan memproses pembayaran/pencairan setelah otorisasi lengkap (DIV-03).

**Aturan Larangan *Self-Approval*:** Seseorang atau satu unit kerja **dilarang** menyetujui sendiri pengajuan yang dibuat dan diverifikasinya. Pada organisasi tahap awal dengan keterbatasan personel (seperti model *solo-founder*), setiap keputusan bernilai material atau berisiko tinggi wajib melewati mekanisme pencatatan verifikasi ganda (*dual-check log*) dan penandatanganan eksplisit oleh Pimpinan JPAIS dengan jejak audit permanen.

---

## 2. Matriks RACI Lintas Divisi

Keterangan Peran:
- **R = Responsible** (Pelaksana utama aktivitas)
- **A = Accountable** (Pemilik akuntabilitas tunggal — **tepat satu `A` per baris aktivitas**)
- **C = Consulted** (Pihak yang dimintai masukan substantif sebelum keputusan)
- **I = Informed** (Pihak yang menerima informasi hasil/keputusan)

*Catatan: `PIM` = Pimpinan Tertinggi JPAIS (Human-in-Command); `PROPOSER` = Divisi Pengusul; `CGA` = Chief Governance Agent (koordinator administratif, tidak pernah memegang `A` untuk keputusan finansial atau persetujuan final).*

| No | Aktivitas Tata Kelola | PIM | DIV-01 (Strat) | DIV-02 (PMO) | DIV-03 (Fin) | DIV-04 (Legal) | DIV-05 (Tech) | DIV-06 (Data) | DIV-07 (Res) | DIV-08 (Ops) | DIV-09 (Part) | DIV-10 (Audit) |
| :-: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | **Strategic planning** | **A** | **R** | C | C | I | C | I | C | I | C | I |
| 2 | **Programme initiation** | I | C | **A** | I | I | C | I | C | I | I | I |
| 3 | **Technical validation** | I | I | C | I | I | **A** | C | I | C | I | I |
| 4 | **Budget estimation** | I | I | C | **A** | I | C | I | I | **R** | C | I |
| 5 | **Financial verification** | I | C | I | **A** | I | I | I | I | C | I | C |
| 6 | **Legal review** | I | I | I | I | **A** | I | C | I | I | C | I |
| 7 | **Risk assessment** | I | I | C | C | C | C | C | I | C | I | **A** |
| 8 | **Executive approval** | **A** | C | C | C | C | C | I | I | I | I | C |
| 9 | **Procurement authorisation** | **A** | I | I | C | C | I | I | I | **R** | I | I |
| 10 | **Expenditure execution** | I | I | I | **A** | I | I | I | I | **R** | I | I |
| 11 | **Monitoring** | I | I | C | C | I | C | C | I | C | I | **A** |
| 12 | **Final reporting** | I | I | **R** | **R** | I | I | C | C | C | I | **A** |

*Catatan khusus baris 2 (Programme initiation):* Divisi Pengusul (`PROPOSER`) bertindak sebagai `R`, sedangkan `DIV-02` memegang `A` untuk memastikan seluruh inisiasi tercatat dalam portofolio organisasi.  
*Catatan khusus baris 12 (Final reporting):* `DIV-10` memegang `A` atas integritas laporan akuntabilitas dan verifikasi akhir sebelum diserahkan kepada `PIM`.

---

## 3. Financial Approval Authority Matrix

Matriks ini menetapkan kerangka kewenangan persetujuan keuangan berdasarkan jenis, nilai, sumber pendanaan, risiko, sifat pengeluaran, delegasi, dan ketersediaan anggaran.

> **PERINGATAN KONFIGURASI:** Seluruh ambang batas nominal di bawah ini menggunakan **placeholder** resmi. **Dilarang mengisi nominal perkiraan.** Pimpinan JPAIS wajib menetapkan angka definitif sebelum matriks ini diaktifkan untuk transaksi nyata.

| Kategori Pengeluaran | Sifat & Risiko | Sumber Pendanaan | Persyaratan Verifikasi Wajib | Kewenangan Persetujuan | Batas Nominal (*Placeholder*) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Pengeluaran Nol Biaya (*Zero-Cost*)** | Menggunakan infrastruktur lokal, *open-source*, *synthetic data*, atau *free-tier* resmi | Internal / Tanpa Dana | Verifikasi teknis (`DIV-05`), cek lisensi & privasi (`DIV-04`), cek data (`DIV-06`) | Kepala `DIV-02` & `DIV-05` (dengan notifikasi ke `PIM`) | `Rp 0` (Tetap wajib otorisasi jika menyentuh data non-publik) |
| **2. Pengeluaran Rutin Sesuai Anggaran** | Operasional terencana yang sudah tercantum dalam *Annual Budget Plan* disetujui | Anggaran Internal Disetujui | Cek ketersediaan pagu (`DIV-03`) & bukti penerimaan (`DIV-08`) | Pejabat Terdelegasi (`[Jabatan Ditetapkan Pimpinan]`) | `s.d. [Batas Nominal Tier 1 — Ditetapkan Pimpinan]` |
| **3. Pengeluaran Baru (*Unbudgeted / New*)** | Kebutuhan baru di luar rencana anggaran tahunan atau aktivasi layanan baru | Internal / Cadangan | Proposal lengkap Stage 1–6 + *Financial Justification Engine* + Skor Kesiapan | Pimpinan Tertinggi JPAIS (`PIM`) | `Seluruh nilai di atas Rp 0` atau `[Batas Tier 2 — Ditetapkan Pimpinan]` |
| **4. Perubahan Anggaran (*Budget Change*)** | Pergeseran antar-pos atau penambahan pagu program berjalan | Anggaran Program / Tambahan | Analisis deviasi (`DIV-03`) & dampak risiko (`DIV-10`) sesuai SOP-12 | Pimpinan Tertinggi JPAIS (jika material) / Delegasi (jika di bawah ambang) | `[Ambang Materialitas % dan Rp — Ditetapkan Pimpinan]` |
| **5. Komitmen Berulang (*Recurring*)** | Langganan, *hosting*, API berbayar, sewa berkala | Internal / Hibah | **Wajib menghitung total komitmen penuh** selama masa kontrak/tahun + uji alternatif *open-source* | Pimpinan Tertinggi JPAIS (`PIM`) — Dilarang aktivasi *auto-renew* tanpa izin | `Berdasarkan Total Komitmen: [Batas Ditetapkan Pimpinan]` |
| **6. Kontrak & Kemitraan Eksternal** | MoU, perjanjian kerja sama, pengadaan vendor, kontrak hibah (*grant*) | Hibah / Mitra / Internal | Pemeriksaan hukum, HKI, dan kewajiban kontraktual (`DIV-04`) | Pimpinan Tertinggi JPAIS (`PIM`) | `Seluruh nilai (wajib legal review tanpa batas minimum)` |
| **7. Pengeluaran Tidak Terduga (*Contingency*)** | Darurat operasional, perbaikan infrastruktur kritis | Dana Cadangan / Khusus | Justifikasi tertulis urgensi + verifikasi cepat `DIV-03` & `DIV-10` | **Eskalasi langsung kepada Pimpinan Tertinggi JPAIS** | `[Batas Darurat — Ditetapkan Pimpinan]` |
| **8. Pengeluaran Berisiko Tinggi** | Melibatkan data sensitif/perkara, AI pihak ketiga eksternal, atau implikasi regulasi tinggi | Semua Sumber | Pemeriksaan tambahan `DIV-04` (*Data Protection Assessment*) & `DIV-10` (*Risk Audit*) | Pimpinan Tertinggi JPAIS (`PIM`) | `Seluruh nilai (Persetujuan eksplisit wajib)` |

---

## 4. Prinsip Pencatatan Persetujuan

1. **Identitas Pemberi Persetujuan:** Setiap persetujuan wajib mencatat nama lengkap, jabatan, peran kewenangan, tanggal/waktu (*timestamp*), serta catatan syarat (jika disetujui bersyarat).
2. **Pemisahan Persetujuan Proposal vs. Pencairan:** Persetujuan atas *Executive Financial Approval Memo* hanya mengunci pagu anggaran program. Pencairan dana atau penerbitan *Purchase Order* tetap memerlukan otorisasi pengeluaran terpisah sesuai **SOP-11**.
3. **Pelarangan Persetujuan Oleh AI:** AI agent hanya diperbolehkan menyiapkan paket verifikasi, menghitung skor kesiapan, dan mencatat status; keputusan hukum dan finansial hanya sah jika dilakukan oleh manusia yang berwenang.
