"""JIGIS v2.0 — Financial Justification Engine, Readiness Score & Audit Trail Helper.

Catatan Tata Kelola:
- Modul ini bersifat read-only / advisory terhadap keputusan keuangan.
- Tidak ada fungsi persetujuan otomatis maupun pencairan dana otomatis.
"""

from __future__ import annotations

import json
import sqlite3
from dataclasses import dataclass
from pathlib import Path
from typing import Any


READINESS_WEIGHTS: dict[str, int] = {
    "strategic_alignment": 15,
    "need_clarity": 10,
    "business_process": 15,
    "technical_feasibility": 10,
    "cost_reasonableness": 15,
    "outputs_and_outcomes": 15,
    "legal_and_risk_compliance": 10,
    "document_completeness": 10,
}


@dataclass(frozen=True)
class ReadinessResult:
    total_score: int
    interpretation: str
    breakdown: dict[str, int]


def interpret_readiness_score(score: int) -> str:
    if score >= 90:
        return "Siap dipertimbangkan pimpinan"
    if score >= 80:
        return "Siap setelah perbaikan minor"
    if score >= 70:
        return "Revisi diperlukan"
    if score >= 50:
        return "Perbaikan substansial diperlukan"
    return "Belum siap diajukan"


def calculate_readiness_score(scores: dict[str, int]) -> ReadinessResult:
    """Menghitung Financial Approval Readiness Score (0-100) dengan validasi bobot."""
    validated: dict[str, int] = {}
    for key, max_weight in READINESS_WEIGHTS.items():
        if key not in scores:
            raise ValueError(f"Kriteria wajib tidak ditemukan: {key}")
        val = int(scores[key])
        if val < 0 or val > max_weight:
            raise ValueError(f"Skor '{key}' ({val}) harus berada di antara 0 dan {max_weight}.")
        validated[key] = val

    total = sum(validated.values())
    return ReadinessResult(
        total_score=total,
        interpretation=interpret_readiness_score(total),
        breakdown=validated,
    )


def calculate_financial_indicators(
    items: list[dict[str, Any]],
    deliverable_count: int = 0,
    research_output_count: int = 0,
    dataset_count: int = 0,
    evaluated_model_count: int = 0,
    approved_budget_idr: float | None = None,
    actual_expenditure_idr: float | None = None,
) -> dict[str, float | None]:
    """Menghitung indikator keuangan hanya untuk metrik yang relevan dan memiliki data."""
    total_project_cost = sum(
        float(it["volume"]) * float(it["unit_price_idr"]) * int(it.get("frequency", 1))
        for it in items
    )
    total_maintenance = sum(float(it.get("maintenance_cost_idr", 0.0)) for it in items)
    tco = total_project_cost + total_maintenance

    budget_variance = None
    if approved_budget_idr is not None and actual_expenditure_idr is not None:
        budget_variance = float(approved_budget_idr) - float(actual_expenditure_idr)

    return {
        "total_project_cost_idr": total_project_cost,
        "total_maintenance_cost_idr": total_maintenance,
        "total_cost_of_ownership_idr": tco,
        "cost_per_deliverable_idr": (total_project_cost / deliverable_count) if deliverable_count > 0 else None,
        "cost_per_research_output_idr": (total_project_cost / research_output_count) if research_output_count > 0 else None,
        "cost_per_dataset_idr": (total_project_cost / dataset_count) if dataset_count > 0 else None,
        "cost_per_evaluated_model_idr": (total_project_cost / evaluated_model_count) if evaluated_model_count > 0 else None,
        "budget_variance_idr": budget_variance,
    }


def init_database(db_path: str | Path, schema_path: str | Path) -> sqlite3.Connection:
    """Menginisialisasi database SQLite JIGIS dan tabel divisi awal."""
    conn = sqlite3.connect(str(db_path))
    conn.row_factory = sqlite3.Row
    schema_sql = Path(schema_path).read_text(encoding="utf-8")
    conn.executescript(schema_sql)

    divisions = [
        ("DIV-01", "Strategic Planning & Institutional Development", "Arah strategis, roadmap, AWP, KPI"),
        ("DIV-02", "Programme & Project Management", "Portofolio program, charter, WBS, jadwal"),
        ("DIV-03", "Finance, Budgeting & Resource Management", "Anggaran, kewajaran harga, cash-flow, laporan keuangan"),
        ("DIV-04", "Legal, Ethics & Regulatory Compliance", "Hukum, kontrak, lisensi, HKI, perlindungan data"),
        ("DIV-05", "Technology, AI & Infrastructure Engineering", "Arsitektur, Qdrant, Neo4j, Python pipelines, evaluasi AI"),
        ("DIV-06", "Data Governance & Knowledge Management", "Lifecycle data, metadata, provenance, klasifikasi"),
        ("DIV-07", "Research, Policy & Evaluation", "Riset kebijakan, metodologi, evaluasi dampak, publikasi"),
        ("DIV-08", "Operations, Procurement & Administration", "Operasional, aset, inventaris, pengadaan"),
        ("DIV-09", "Partnership, Funding & Business Development", "Kemitraan, hibah, proposal dana, keberlanjutan"),
        ("DIV-10", "Monitoring, Evaluation, Risk & Internal Audit", "Pengawasan independen, risiko, audit internal"),
    ]
    conn.executemany(
        "INSERT OR IGNORE INTO divisions (division_code, division_name, mandate_summary) VALUES (?, ?, ?)",
        divisions,
    )
    conn.commit()
    return conn


def append_audit_event(
    conn: sqlite3.Connection,
    actor_id: str,
    actor_type: str,
    action_type: str,
    target_table: str,
    target_id: str,
    new_state: dict[str, Any],
    previous_state: dict[str, Any] | None = None,
    process_id: str | None = None,
) -> int:
    """Menambahkan entri baru ke tabel audit_trail (append-only)."""
    cur = conn.execute(
        """
        INSERT INTO audit_trail (
            actor_id, actor_type, action_type, target_table, target_id,
            previous_state_json, new_state_json, process_id
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        """,
        (
            actor_id,
            actor_type,
            action_type,
            target_table,
            target_id,
            json.dumps(previous_state, ensure_ascii=False) if previous_state is not None else None,
            json.dumps(new_state, ensure_ascii=False),
            process_id,
        ),
    )
    conn.commit()
    return int(cur.lastrowid)


def fetch_dashboard_metrics(conn: sqlite3.Connection) -> dict[str, Any]:
    """Mengambil 12 metrik Governance Dashboard langsung dari view terverifikasi."""
    row = conn.execute("SELECT * FROM v_governance_dashboard_metrics").fetchone()
    return dict(row) if row is not None else {}
