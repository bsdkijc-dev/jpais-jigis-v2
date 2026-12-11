# JPAIS INTEGRATED BUSINESS PROCESS CATALOGUE
**Sistem:** JPAIS Interdepartmental Governance Intelligence System (JIGIS) v2.0  
**Dokumen:** JIGIS-PROC-02 | **Status:** Draf Desain untuk Persetujuan Pimpinan  
**Siklus Terpadu:** `STRATEGY → PROGRAMME → REQUIREMENT → BUDGET → VERIFICATION → APPROVAL → IMPLEMENTATION → MONITORING → EVALUATION → ACCOUNTABILITY`

---

## 1. Aturan Dasar Katalog Proses Bisnis

1. Seluruh divisi JPAIS (DIV-01 s.d. DIV-10) wajib beroperasi dalam satu siklus proses bisnis terpadu di atas.
2. **Aturan Keterlacakan Pengeluaran:** Tidak boleh ada pengeluaran atau komitmen sumber daya yang tidak memiliki hubungan langsung dengan *Process ID* dan program yang telah teridentifikasi dan disetujui.
3. Setiap proses wajib memiliki 11 atribut tata kelola yang terisi lengkap sebelum dianggap sah.

---

## 2. Katalog Proses Terpadu (PROC-01 s.d. PROC-10)

### PROC-01 — Strategic Alignment & Portfolio Prioritisation (`STRATEGY`)
- **Process ID:** `PROC-01`
- **Process Owner:** Kepala DIV-01 (Strategic Planning & Institutional Development)
- **Input:** Mandat JPAIS, evaluasi tahun sebelumnya, peta kebutuhan riset/kebijakan peradilan, kapasitas infrastruktur lokal.
- **Activities:** Pemetaan arah strategis, penyusunan *Annual Work Programme*, penetapan KPI organisasi, pemeringkatan prioritas program (*Programme Priority Matrix*).
- **Output:** Strategic Plan, Annual Work Plan, Programme Priority Matrix.
- **Supporting Documents:** Dokumen visi/misi JPAIS, laporan kinerja periode sebelumnya, daftar kapasitas sumber daya internal.
- **Responsible Division:** DIV-01 (berkonsultasi dengan DIV-02, DIV-05, DIV-07, DIV-09).
- **Approving Authority:** Pimpinan Tertinggi JPAIS (*Human-in-Command*).
- **Financial Implications:** Menetapkan pagu prioritas dan prinsip *zero-cost-first* bagi seluruh portofolio tahunan; belum menimbulkan komitmen kas.
- **Risk Controls:** Penilaian keselarasan strategis wajib dilakukan sebelum inisiasi program; larangan program ad-hoc di luar peta jalan.
- **Completion Criteria:** Strategic Plan dan Annual Work Plan disahkan secara tertulis oleh pimpinan dan tercatat dalam repositori tata kelola.

---

### PROC-02 — Programme Initiation & Concept Definition (`PROGRAMME`)
- **Process ID:** `PROC-02`
- **Process Owner:** Kepala DIV-02 (Programme & Project Management) bersama Divisi Pengusul
- **Input:** Annual Work Plan (`PROC-01`), identifikasi masalah hukum/kebijakan/teknis.
- **Activities:** Perumusan masalah, kebutuhan, tujuan, sasaran, target hasil, serta verifikasi kesesuaian dengan prioritas JPAIS.
- **Output:** Programme Concept Note, Project Charter awal.
- **Supporting Documents:** Ringkasan latar belakang kebutuhan, referensi riset/regulasi terkait.
- **Responsible Division:** Divisi Pengusul & DIV-02.
- **Approving Authority:** Kepala DIV-01 (kesesuaian strategi) dan Kepala DIV-02 (kelayakan portofolio).
- **Financial Implications:** Identifikasi awal apakah kegiatan dapat dijalankan dengan biaya nol (*zero-cost*) atau memerlukan anggaran baru.
- **Risk Controls:** Penolakan otomatis jika tidak merujuk pada kode program dalam Annual Work Plan.
- **Completion Criteria:** Programme Concept Note lengkap dan memperoleh nomor registrasi pengajuan resmi.

---

### PROC-03 — Technical & Operational Requirement Assessment (`REQUIREMENT`)
- **Process ID:** `PROC-03`
- **Process Owner:** Kepala DIV-05 (Technology, AI & Infrastructure Engineering)
- **Input:** Programme Concept Note (`PROC-02`), inventaris infrastruktur lokal (Dell Precision 7540, GEEKOM A8, Qdrant, Neo4j, PostgreSQL, Ollama) dan inventaris dataset (`DIV-06`).
- **Activities:** Uji kelayakan teknis, identifikasi aset/komponen yang dapat digunakan ulang (*reuse*), pencarian alternatif *open-source* dan *synthetic data*, pemetaan dependensi lintas divisi, validasi WBS dan jadwal oleh DIV-02.
- **Output:** Technical Feasibility Assessment, Business Process and Implementation Plan.
- **Supporting Documents:** Daftar aset DIV-08, Dataset Inventory DIV-06, spesifikasi arsitektur lokal.
- **Responsible Division:** DIV-05 (teknis), DIV-06 (data), DIV-02 (proses & jadwal).
- **Approving Authority:** Kepala DIV-05 (kelayakan teknis) dan Kepala DIV-02 (validasi proses bisnis).
- **Financial Implications:** Memastikan tidak ada pengajuan biaya perangkat lunak/komputasi berbayar jika alternatif lokal atau *open-source* memadai.
- **Risk Controls:** Daftar periksa wajib *Zero-Cost & Open-Source Alternative Check* sebelum masuk tahap penganggaran.
- **Completion Criteria:** Dokumen Technical Feasibility Assessment dan Implementation Plan ditandatangani secara teknis dan operasional.

---

### PROC-04 — Budget Estimation & Financial Justification (`BUDGET`)
- **Process ID:** `PROC-04`
- **Process Owner:** Kepala DIV-03 (Finance, Budgeting & Resource Management)
- **Input:** Business Process & Implementation Plan (`PROC-03`), analisis kebutuhan perangkat keras/lunak (`DIV-05`), rencana pengadaan (`DIV-08`), informasi sumber pendanaan (`DIV-09`).
- **Activities:** Penyusunan anggaran terperinci (*itemised budget*: volume, harga satuan, dasar bukti harga, frekuensi), analisis alternatif biaya lebih murah/nol biaya, proyeksi *cash-flow*, serta perhitungan *Financial Justification Engine* dan *Total Cost of Ownership* (TCO).
- **Output:** Detailed Budget and Financial Justification, Financial Feasibility Assessment.
- **Supporting Documents:** Bukti kewajaran harga (penawaran/referensi publik yang dapat diverifikasi), catatan ketersediaan dana.
- **Responsible Division:** DIV-03 (didukung DIV-08 untuk data harga pasar dan DIV-09 untuk sumber dana).
- **Approving Authority:** Kepala DIV-03 (validasi struktur anggaran).
- **Financial Implications:** Menghasilkan total estimasi biaya program dan indikator efisiensi biaya (*cost per deliverable*).
- **Risk Controls:** Penolakan terhadap estimasi tanpa dasar bukti harga; larangan asumsi layanan berbayar otomatis/gratis permanen.
- **Completion Criteria:** Seluruh 10 pertanyaan *Financial Justification Engine* terjawab dan item biaya terverifikasi.

---

### PROC-05 — Legal, Data, Risk & Cross-Division Verification (`VERIFICATION`)
- **Process ID:** `PROC-05`
- **Process Owner:** Kepala DIV-04 (Legal & Compliance) dan Kepala DIV-10 (Risk & Internal Audit)
- **Input:** Proposal lengkap (`PROC-02` s.d. `PROC-04`).
- **Activities:** Pemeriksaan kepatuhan hukum, kontrak/kemitraan, lisensi *open-source*, HKI, penilaian perlindungan data (jika menyentuh data non-publik/pribadi), evaluasi desain pengendalian risiko oleh DIV-10, serta tinjauan lintas divisi (*Interdepartmental Review Record* dengan status `ACCEPTED / REVISED / REJECTED / PENDING`).
- **Output:** Compliance and Risk Assessment, Interdepartmental Review Record, skor *Financial Approval Readiness* (0–100).
- **Supporting Documents:** Legal Compliance Checklist, Data Protection Assessment, Risk Register awal.
- **Responsible Division:** DIV-04, DIV-10, serta seluruh divisi terkait untuk komentar lintas divisi.
- **Approving Authority:** Kepala DIV-04 (kepatuhan hukum/data) dan Kepala DIV-10 (kecukupan kontrol risiko).
- **Financial Implications:** Mengidentifikasi potensi liabilitas hukum, biaya lisensi tersembunyi, atau risiko penalti kontrak.
- **Risk Controls:** Pemisahan fungsi mutlak: DIV-04 dan DIV-10 tidak boleh menjadi pengusul pada proposal yang diverifikasi; status komentar `REJECTED` atau `PENDING` kritis memblokir pengajuan ke pimpinan.
- **Completion Criteria:** Seluruh tinjauan lintas divisi selesai dan skor kesiapan dihitung secara objektif.

---

### PROC-06 — Executive Decision & Financial Approval (`APPROVAL`)
- **Process ID:** `PROC-06`
- **Process Owner:** JPAIS Chief Governance Agent (penyusun paket) / Pimpinan JPAIS (pengambil keputusan)
- **Input:** Paket proposal terverifikasi (`PROC-05`), *Executive Financial Approval Memo* (maksimal 2 halaman).
- **Activities:** Penyusunan paket keputusan oleh Chief Governance Agent, peninjauan oleh pimpinan berwenang, penetapan keputusan manusia: `APPROVED`, `APPROVED WITH CONDITIONS`, `RETURNED FOR REVISION`, atau `REJECTED`.
- **Output:** Executive Financial Approval Memo yang ditandatangani pimpinan, pencatatan syarat persetujuan.
- **Supporting Documents:** Seluruh dokumen pendukung Stage 1–6.
- **Responsible Division:** Chief Governance Coordination Agent (administrasi paket); Pimpinan JPAIS (keputusan).
- **Approving Authority:** Pimpinan Berwenang sesuai *Delegation of Authority Matrix* (`[Batas Kewenangan Ditetapkan Pimpinan]`).
- **Financial Implications:** Mengunci pagu anggaran yang disetujui (*locked approved budget*) dan kode program; **belum** berarti pencairan dana otomatis.
- **Risk Controls:** AI agent dilarang keras menyetujui proposal; persetujuan hanya sah dengan identitas pemberi persetujuan manusia dan tanggal tercatat.
- **Completion Criteria:** Keputusan pimpinan tercatat permanen pada *audit trail* dan dikomunikasikan ke DIV-02, DIV-03, dan DIV-08.

---

### PROC-07 — Implementation, Procurement & Expenditure Control (`IMPLEMENTATION`)
- **Process ID:** `PROC-07`
- **Process Owner:** Project Owner (`DIV-02` / Divisi Teknis) dan Kepala DIV-08 (Procurement) serta Kepala DIV-03 (Otorisasi Pengeluaran)
- **Input:** Executive Financial Approval Memo (`PROC-06`), syarat persetujuan, jadwal pengeluaran.
- **Activities:** Penetapan *project owner* dan kode anggaran, pelaksanaan pengadaan barang/jasa melalui DIV-08, otorisasi pencairan/pengeluaran terpisah oleh DIV-03, pencatatan transaksi dan penyimpanan bukti pengeluaran, serta pengelolaan perubahan anggaran (SOP-12) jika terjadi deviasi.
- **Output:** Deliverables proyek, Procurement Evaluation, catatan transaksi terverifikasi, Asset Register terbaru.
- **Supporting Documents:** Bukti penerimaan barang/jasa, faktur/kuitansi resmi, persetujuan perubahan anggaran (jika ada).
- **Responsible Division:** Divisi Pelaksana (eksekusi kerja), DIV-08 (pengadaan & penerimaan), DIV-03 (otorisasi & pencatatan keuangan).
- **Approving Authority:** Pejabat Berwenang sesuai matriks untuk otorisasi pengeluaran dan perubahan anggaran.
- **Financial Implications:** Realisasi komitmen dan pengeluaran aktual terhadap anggaran yang dikunci.
- **Risk Controls:** Pemisahan 4 fungsi (Pengusul ≠ Pemeriksa ≠ Pemberi Persetujuan ≠ Pelaksana Pembayaran); setiap pengeluaran tanpa kode program disetujui diblokir.
- **Completion Criteria:** Seluruh *deliverables* selesai diterima secara administratif dan teknis, serta seluruh transaksi memiliki bukti sah.

---

### PROC-08 — Continuous Monitoring & Internal Control (`MONITORING`)
- **Process ID:** `PROC-08`
- **Process Owner:** Kepala DIV-10 (Monitoring, Evaluation, Risk & Internal Audit)
- **Input:** Data realisasi anggaran (`DIV-03`), laporan kemajuan proyek (`DIV-02`), bukti transaksi (`DIV-08`), *Risk Register*.
- **Activities:** Perbandingan rencana vs. realisasi (anggaran, jadwal, *output*, *outcome*), verifikasi bukti pengeluaran secara independen, deteksi penyimpangan atau *bottleneck* lintas divisi, pemutakhiran *Monitoring Dashboard*.
- **Output:** Monitoring Dashboard terbarukan, Internal Control Report, Corrective Action Register.
- **Supporting Documents:** Log transaksi keuangan, log audit sistem, laporan kemajuan berkala.
- **Responsible Division:** DIV-10 (didukung penyediaan data oleh DIV-02 dan DIV-03).
- **Approving Authority:** Kepala DIV-10 (penerbitan laporan kontrol) dan Pimpinan JPAIS (tindak lanjut eskalasi).
- **Financial Implications:** Mencegah pembengkakan biaya (*cost overrun*), mengidentifikasi sisa anggaran, dan menahan pencairan jika ditemukan penyimpangan.
- **Risk Controls:** Independensi DIV-10; pelaporan berbasis data terverifikasi (dilarang menampilkan angka simulasi sebagai realisasi).
- **Completion Criteria:** Laporan pemantauan berkala diterbitkan dan seluruh temuan tercatat dalam *Corrective Action Register*.

---

### PROC-09 — Programme & Impact Evaluation (`EVALUATION`)
- **Process ID:** `PROC-09`
- **Process Owner:** Kepala DIV-07 (Research, Policy & Evaluation) dan Kepala DIV-10
- **Input:** Output proyek (`PROC-07`), protokol evaluasi (`DIV-07`), data pemantauan (`PROC-08`).
- **Activities:** Pengukuran validitas hasil riset/sistem AI, evaluasi dampak kebijakan/organisasi, penilaian efisiensi biaya (*cost efficiency*, *budget variance*), perumusan pembelajaran (*lessons learned*).
- **Output:** Programme Evaluation, Impact Assessment, Technical/Research Evaluation Report.
- **Supporting Documents:** Dataset evaluasi, log pengujian sistem AI, umpan balik pemangku kepentingan.
- **Responsible Division:** DIV-07 (evaluasi substansi/dampak) & DIV-10 (evaluasi kepatuhan/kinerja).
- **Approving Authority:** Kepala DIV-07 dan Kepala DIV-10, diketahui Pimpinan JPAIS.
- **Financial Implications:** Mengukur nilai manfaat (*value for money*) dari anggaran yang telah dikeluarkan sebagai dasar alokasi periode berikutnya.
- **Risk Controls:** Protokol evaluasi ditetapkan sebelum eksekusi untuk mencegah bias pasca-kegiatan.
- **Completion Criteria:** Laporan evaluasi dampak dan kinerja selesai dan terarsip.

---

### PROC-10 — Project Closure, Handover & Accountability (`ACCOUNTABILITY`)
- **Process ID:** `PROC-10`
- **Process Owner:** Kepala DIV-02 (penutupan proyek) dan Kepala DIV-03 (rekonsiliasi keuangan akhir)
- **Input:** Laporan evaluasi (`PROC-09`), catatan transaksi final (`DIV-03`), daftar aset/data (`DIV-08` & `DIV-06`).
- **Activities:** Rekonsiliasi final anggaran disetujui vs. realisasi, verifikasi akhir *output*, serah terima aset fisik/digital dan repositori data, penyusunan *Lessons Learned*, pengarsipan permanen rekam jejak audit.
- **Output:** Final Financial Report, Project Completion Report, Output Verification, Asset and Data Handover, Final Accountability Record.
- **Supporting Documents:** Seluruh dokumen dari `PROC-01` s.d. `PROC-09`.
- **Responsible Division:** DIV-02, DIV-03, DIV-06, DIV-08, dengan verifikasi akhir oleh DIV-10.
- **Approving Authority:** Pimpinan Berwenang JPAIS.
- **Financial Implications:** Penutupan kode anggaran proyek dan pengembalian sisa pagu (jika ada) ke kas/alokasi organisasi.
- **Risk Controls:** Kode proyek tidak dapat ditutup sebelum rekonsiliasi keuangan selesai dan *asset/data handover* ditandatangani.
- **Completion Criteria:** Seluruh 6 dokumen penutupan proyek lengkap, disetujui pimpinan, dan terkunci dalam arsip audit permanen.
