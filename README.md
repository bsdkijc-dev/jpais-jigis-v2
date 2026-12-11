# JPAIS Interdepartmental Governance Intelligence System (JIGIS) v2.0

Paket rilis resmi JIGIS v2.0 untuk repositori GitHub (`bsdkijc-dev`), GitHub Pages, dan dataset Kaggle (`judicialcollege`).

## Isi Paket
- `docs/` — 5 dokumen tata kelola (Charter 10 Divisi, Katalog Proses Terpadu, Matriks RACI & Kewenangan, SOP-01 s.d. SOP-15, Desain Workflow & Dashboard)
- `config/jigis_governance_config.yaml` — Konfigurasi divisi, RACI, hak akses, dan placeholder ambang kewenangan
- `db/jigis_audit_schema.sql` — Skema SQLite *append-only* dengan proteksi trigger `UPDATE`/`DELETE`
- `src/jigis_readiness_engine.py` — Mesin kalkulasi *Readiness Score* (100 poin) & indikator keuangan
- `src/jigis_dashboard_app.py` — Prototipe *read-only* Streamlit (tanpa eksekusi transaksi otomatis)
- `docs_site/index.html` — Halaman statis siap-publikasi untuk GitHub Pages
- `kaggle/dataset-metadata.json` — Metadata dataset Kaggle (default: private)
- `publish_jigis_bundle.sh` — Skrip eksekusi lokal di workstation Dell Precision 7540
