# JIGIS FINANCIAL APPROVAL WORKFLOW & EXECUTIVE DASHBOARD DESIGN

**Sistem:** JPAIS Interdepartmental Governance Intelligence System (JIGIS) v2.0

**Dokumen:** JIGIS-SYS-05 | **Status:** Draf Desain & Prototipe untuk Persetujuan Pimpinan

> **Pembatasan Tahap Awal:** Sesuai arahan implementasi, dokumen ini menetapkan desain *Financial Approval Workflow*, mesin justifikasi & skor kesiapan, template *Executive Decision Memo*, kontrol pasca-persetujuan, spesifikasi *Governance Dashboard*, serta arsitektur digital lokal **tanpa mengaktifkan modul transaksi atau pengeluaran uang otomatis**.

## 1. Alur Kerja Pengajuan Anggaran (10 Stage)

Setiap usulan program dan anggaran bergerak secara berurutan melalui sepuluh tahap berikut:

 1. **Stage 1 — Programme Initiation:** Divisi pengusul merumuskan masalah, kebutuhan, tujuan, sasaran, hasil yang diharapkan, dan keterkaitan strategis JPAIS → *Dokumen: Programme Concept Note*.

 2. **Stage 2 — Technical Assessment:** DIV-05 memeriksa kelayakan teknis, kebutuhan sumber daya, kecukupan infrastruktur lokal yang sudah tersedia, alternatif *open-source*, peluang *reuse*, dan risiko implementasi → *Dokumen: Technical Feasibility Assessment*.

 3. **Stage 3 — Business Process Validation:** DIV-02 menguji urutan aktivitas, pembagian tugas, dependensi, jadwal, kebutuhan lintas divisi, dan kriteria keberhasilan → *Dokumen: Business Process and Implementation Plan*.

 4. **Stage 4 — Financial Planning:** DIV-03 menyusun *itemised budget* (volume, harga satuan, basis biaya, frekuensi, total estimasi), sumber pendanaan, kebutuhan *cash-flow*, dan alternatif biaya → *Dokumen: Detailed Budget and Financial Justification*.

 5. **Stage 5 — Legal and Risk Verification:** DIV-04 memeriksa kewenangan, lisensi, kontrak, perlindungan data, dan kewajiban hukum; DIV-10 memeriksa desain pengendalian risiko → *Dokumen: Compliance and Risk Assessment*.

 6. **Stage 6 — Cross-Division Review:** Seluruh divisi berkepentingan memberikan komentar teknis, keuangan, operasional, hukum, dan strategis. Setiap komentar wajib berstatus `ACCEPTED` / `REVISED` / `REJECTED` / `PENDING` → *Dokumen: Interdepartmental Review Record*.

 7. **Stage 7 — Executive Approval:** Chief Governance Agent menyusun satu paket pengajuan yang siap diputuskan dalam bentuk *Executive Financial Approval Memo*. Pimpinan manusia menerima 3 opsi rekomendasi (A. Disetujui, B. Disetujui bersyarat, C. Dikembalikan untuk perbaikan) dan menetapkan keputusan final.

 8. **Stage 8 — Implementation and Expenditure Control:** Penetapan *project owner*, penguncian batas anggaran, pencatatan syarat persetujuan, eksekusi sesuai prosedur, pencatatan transaksi, penyimpanan bukti pengeluaran, serta pengelolaan perubahan kebutuhan (SOP-12).

 9. **Stage 9 — Monitoring and Evaluation:** Perbandingan anggaran disetujui vs. digunakan, *output* tercapai vs. target, *outcome* yang dihasilkan, jadwal rencana vs. realisasi, serta risiko yang muncul.

10. **Stage 10 — Closure and Accountability:** Penyelesaian 6 dokumen penutupan (*Final Financial Report*, *Project Completion Report*, *Output Verification*, *Lessons Learned*, *Asset and Data Handover*, *Final Accountability Record*).

## 2. Financial Justification Engine

### 2.1 Sepuluh Pertanyaan Wajib Justifikasi Proposal

Setiap proposal wajib menjawab secara tertulis dan berbasis bukti:

 1. Mengapa kegiatan ini diperlukan?

 2. Mengapa harus dilaksanakan sekarang?

 3. Apa hubungan dengan prioritas JPAIS?

 4. Mengapa sumber daya yang tersedia belum mencukupi?

 5. Apakah terdapat alternatif tanpa biaya (*zero-cost*)?

 6. Apakah ada alternatif yang lebih murah?

 7. Apakah harga memiliki dasar bukti?

 8. Apakah pengeluaran dapat ditunda?

 9. Apa hasil terukur yang diperoleh?

10. Bagaimana biaya akan dipertanggungjawabkan?

### 2.2 Indikator Kalkulasi Keuangan (Hanya Indikator Relevan & Data Terverifikasi)

* **Total Project Cost:** $\sum (\text{Volume}_i \times \text{Unit Price}_i \times \text{Frequency}_i)$

* **Cost per Deliverable:** $\text{Total Project Cost} / \text{Jumlah Deliverable Disetujui}$

* **Cost per Research Output:** $\text{Total Project Cost} / \text{Jumlah Publikasi atau Policy Report}$ *(jika relevan)*

* **Cost per Dataset:** $\text{Biaya Terkait Data} / \text{Jumlah Dataset Terkurasi}$ *(jika relevan)*

* **Cost per Evaluated Model:** $\text{Biaya Komputasi/Evaluasi} / \text{Jumlah Model Terevaluasi}$ *(jika relevan)*

* **Cost Efficiency:** Perbandingan biaya aktual/usulan terhadap *baseline* alternatif atau hasil yang dicapai.

* **Budget Variance:** $\text{Approved Budget} - \text{Actual Expenditure}$ (serta persentase deviasi).

* **Cost of Maintenance:** Proyeksi biaya pemeliharaan berkala pasca-implementasi.

* **Total Cost of Ownership (TCO):** $\text{Initial Cost} + \sum \text{Maintenance \& Recurring Cost selama Umur Layanan}$.

## 3. Financial Approval Readiness Score (Skala 100 Poin)

| Kriteria Penilaian | Bobot Maksimal | Fokus Verifikasi | 
| ----- | ----- | ----- | 
| Kesesuaian strategi | 15 | Keterkaitan dengan *Strategic Plan* & *Programme Priority Matrix* | 
| Kejelasan kebutuhan | 10 | Ketajaman masalah, urgensi, dan alasan sumber daya ada belum cukup | 
| Business process | 15 | Kejelasan WBS, alur kerja, RACI, dependensi, dan jadwal | 
| Kelayakan teknis | 10 | Pemanfaatan infrastruktur lokal, *open-source*, dan mitigasi teknis | 
| Kewajaran biaya | 15 | Kelengkapan *itemised budget*, bukti harga, dan analisis alternatif | 
| Output dan outcome | 15 | Keterukuran *deliverable*, KPI, dan dampak kebijakan/riset | 
| Legal dan risk compliance | 10 | Kepatuhan hukum, lisensi, privasi data, dan kontrol risiko | 
| Kelengkapan dokumen | 10 | Ketersediaan dokumen pendukung Stage 1–6 tanpa status `REJECTED` | 
| **Total** | **100** | — | 

**Interpretasi Skor:**

* **90–100:** Siap dipertimbangkan pimpinan.

* **80–89:** Siap setelah perbaikan minor.

* **70–79:** Revisi diperlukan.

* **50–69:** Perbaikan substansial diperlukan.

* **Di bawah 50:** Belum siap diajukan.

*Catatan Tata Kelola:* Skor kesiapan bersifat alat bantu penyaringan administratif dan **tidak menggantikan** penilaian hukum (`DIV-04`), kewenangan otorisasi, atau keputusan final pimpinan.

## 4. Template Executive Decision Memo (Maksimal 2 Halaman)

```
# JPAIS EXECUTIVE FINANCIAL APPROVAL MEMO

**Nomor pengajuan:** [JIGIS-REQ-YYYY-NNN]  
**Tanggal:** [DD/MM/YYYY]  
**Divisi pengusul:** [DIV-XX — Nama Divisi]  
**Project owner:** [Nama & Jabatan]  
**Nama program:** [Judul Program]  
**Prioritas strategis:** [Kode & Nama Prioritas AWP]  

1. **Executive Summary:** [Ringkasan eksekutif maksimal 4 kalimat]
2. **Business Need:** [Masalah yang diselesaikan & urgensi saat ini]
3. **Strategic Alignment:** [Keterkaitan langsung dengan pilar & KPI JPAIS]
4. **Business Process:** [Ringkasan proses, RACI, & dependensi lintas divisi]
5. **Technical Feasibility:** [Hasil uji DIV-05, pemanfaatan infrastruktur lokal & open-source]
6. **Budget Breakdown:** [Tabel ringkas item biaya, sumber dana, dan Total Project Cost / TCO]
7. **Financial Justification:** [Ringkasan jawaban 10 pertanyaan & indikator efisiensi biaya]
8. **Alternatives Considered:** [Alternatif zero-cost / biaya lebih rendah yang dievaluasi]
9. **Expected Outputs and Outcomes:** [Target deliverable dan dampak terukur]
10. **Risk and Compliance:** [Ringkasan temuan hukum/privasi DIV-04 & mitigasi risiko DIV-10]
11. **Implementation Timeline:** [Tonggak utama dan tanggal target]
12. **Monitoring and Accountability:** [Mekanisme pelaporan & penanggung jawab verifikasi]
13. **Approval Readiness Score:** [XX / 100 — Kategori Interpretasi]
14. **Recommendation:** [A. Disetujui / B. Disetujui Bersyarat / C. Dikembalikan untuk Perbaikan]
15. **Decision Requested:** [Persetujuan program dan penguncian pagu sebesar Rp ...]

---
**Keputusan pimpinan:**
[ ] APPROVED
[ ] APPROVED WITH CONDITIONS
[ ] RETURNED FOR REVISION
[ ] REJECTED

**Catatan dan syarat keputusan:**  
____________________________________________________________________

**Nama dan jabatan pemberi persetujuan:** ___________________________  
**Tanggal:** ____________________  
**Dokumen pendukung:** [Daftar ID/tautan dokumen Stage 1–6 terlampir]

```

## 5. Kontrol Keuangan Pasca-Persetujuan (*Post-Approval Control*)

Setelah memo berstatus `APPROVED` atau `APPROVED WITH CONDITIONS`, sistem dan DIV-03 wajib menjalankan 12 kontrol:

 1. Mengunci nilai anggaran yang disetujui (*locked budget*).

 2. Mencatat kode program resmi.

 3. Mencatat pemilik anggaran (*budget owner*).

 4. Mencatat sumber pendanaan.

 5. Mencatat seluruh syarat persetujuan pimpinan.

 6. Mencatat jadwal rencana pengeluaran.

 7. Memantau penggunaan dana terhadap pagu terkunci.

 8. Memverifikasi setiap bukti transaksi sebelum dibukukan.

 9. Memantau pencapaian *deliverables* sebelum termin pencairan berikutnya.

10. Mencatat setiap perubahan melalui mekanisme SOP-12.

11. Melakukan rekonsiliasi berkala antara catatan keuangan dan bukti fisik/bank.

12. Menutup proyek dengan paket laporan Stage 10.

**Prinsip Keras:** Persetujuan proposal (**Stage 7**) **tidak sama** dengan persetujuan pencairan dana (**SOP-11**).

## 6. Desain JPAIS Governance Dashboard (12 Komponen)

Seluruh angka pada dashboard wajib ditarik langsung dari tabel transaksi dan dokumen terverifikasi di basis data JIGIS. **Dilarang menampilkan angka simulasi atau dummy sebagai angka aktual.** Pada kondisi awal implementasi (pra-persetujuan desain), seluruh metrik bernilai `0` / `Belum Ada Data Aktual`.

| No | Komponen Dashboard | Sumber Data Terverifikasi | Status Awal (Desain) | 
| ----- | ----- | ----- | ----- | 
| 1 | **Total proposed budget** | Tabel `proposals` (status `SUBMITTED` / `IN_REVIEW`) | `Rp 0 (Belum ada pengajuan aktif)` | 
| 2 | **Total approved budget** | Tabel `approved_budgets` (`status = LOCKED`) | `Rp 0 (Belum ada pagu terkunci)` | 
| 3 | **Total committed budget** | Tabel `procurement_commitments` (`PO_ISSUED`) | `Rp 0` | 
| 4 | **Total actual expenditure** | Tabel `transactions` (`verified = TRUE`) | `Rp 0` | 
| 5 | **Budget remaining** | Kalkulasi: `Approved Budget - Actual Expenditure` | `Rp 0` | 
| 6 | **Pending approvals** | Tabel `proposals` (`stage = 7`, `decision IS NULL`) | `0` | 
| 7 | **Returned proposals** | Tabel `proposals` (`decision = RETURNED_FOR_REVISION`) | `0` | 
| 8 | **Projects at risk** | Tabel `risk_register` (`severity IN ('HIGH','CRITICAL')` / deviasi jadwal/biaya) | `0` | 
| 9 | **Cross-division bottlenecks** | Tabel `review_comments` (`status = PENDING` melewati batas waktu) | `0` | 
| 10 | **Programme delivery status** | Tabel `deliverables` (`COMPLETED` vs. `PLANNED`) | `0 / 0` | 
| 11 | **Financial accountability status** | Tabel `project_closures` (`Stage 10` lengkap vs. proyek selesai) | `0 / 0` | 
| 12 | **Outstanding corrective actions** | Tabel `corrective_actions` (`status != CLOSED`) | `0` | 

## 7. Arsitektur Implementasi Digital Bertahap (Lokal-First)

Mengikuti infrastruktur JPAIS yang telah tersedia pada *workstation* **Dell Precision 7540** dan server lokal **GEEKOM A8**:

1. **Lapisan Konfigurasi & Kebijakan (YAML/JSON):** Menyimpan definisi 10 divisi, matriks RACI, *role permissions*, dan placeholder ambang kewenangan di repositori GitHub terversi.

2. **Lapisan Basis Data Transaksional & Audit Trail (SQLite/DuckDB → PostgreSQL):**

   * Tahap 1 (*Pilot/Single-Node*): SQLite atau DuckDB lokal dengan tabel *append-only* `audit_trail` (dilengkapi *trigger* pencegah `UPDATE`/`DELETE`).

   * Tahap 2 (*Multi-User*): Migrasi ke container **PostgreSQL 16** lokal (`jpais-postgres` pada GEEKOM A8) dengan kontrol akses berbasis peran (*RBAC*).

3. **Lapisan Graf Relasi (Neo4j):** Memanfaatkan **Neo4j** lokal (`jpais-neo4j`) untuk memetakan relasi `(:Strategy)-[:FUNDS]->(:Programme)-[:OWNED_BY]->(:Division)`, dependensi tugas, dan alur persetujuan.

4. **Lapisan Pencarian Semantik (Qdrant):** Memanfaatkan **Qdrant** lokal (`jpais-qdrant`) dan model *embedding* lokal `bge-m3` untuk pencarian semantik atas SOP-01 s.d. SOP-15, proposal terotorisasi, dan catatan audit.

5. **Lapisan Otomasi & Dashboard (Python, LibreOffice, Streamlit):**

   * Python untuk validasi *workflow*, perhitungan *Financial Justification Engine*, dan *Readiness Score*.

   * LibreOffice *headless* untuk ekspor laporan anggaran dan memo keputusan.

   * **Streamlit** lokal untuk antarmuka *Governance Dashboard* internal (hanya-baca terhadap transaksi keuangan; tanpa tombol pencairan otomatis).

**Prinsip Keamanan Data:** Data keuangan sensitif dan data pribadi/perkara dilarang dikirim ke layanan eksternal tanpa penilaian keamanan `DIV-04` dan otorisasi tertulis pimpinan.