#!/usr/bin/env bash
set -euo pipefail

# Jalankan skrip ini dari direktori hasil ekstraksi jpais_jigis_v2_release di Dell Precision 7540
# Pastikan `git`, `gh`, dan `kaggle` sudah terautentikasi secara lokal.

echo "[1/3] Memeriksa kredensial lokal..."
command -v git >/dev/null 2>&1 || { echo "git tidak ditemukan"; exit 1; }
command -v kaggle >/dev/null 2>&1 || { echo "kaggle CLI tidak ditemukan"; exit 1; }

echo "[2/3] Staging dan push ke GitHub (pastikan remote origin sudah disetel)..."
if [ -d ".git" ]; then
  git add .
  git commit -m "feat(jigis): release JIGIS v2.0 governance charter, SOP-01..15, audit schema & read-only dashboard"
  git push origin main
else
  echo "Lewati git push: jalankan 'git init && git remote add origin <REPO_URL>' terlebih dahulu."
fi

echo "[3/3] Staging dataset Kaggle..."
mkdir -p /tmp/jigis_kaggle_stage
cp -r docs config db src README.md kaggle/dataset-metadata.json /tmp/jigis_kaggle_stage/
kaggle datasets create -p /tmp/jigis_kaggle_stage --dir-mode zip || \
  kaggle datasets version -p /tmp/jigis_kaggle_stage -m "JIGIS v2.0 governance & audit prototype" --dir-mode zip

echo "Selesai. Aktifkan GitHub Pages pada Settings -> Pages -> Branch: main (/docs_site) jika belum aktif."
