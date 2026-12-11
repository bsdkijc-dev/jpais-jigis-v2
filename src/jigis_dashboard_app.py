"""JIGIS v2.0 — Prototipe Read-Only Streamlit: Governance Dashboard & Readiness Score Engine.

PENTING:
- Antarmuka ini bersifat READ-ONLY terhadap data keuangan dan TIDAK memiliki tombol
  pencairan dana atau persetujuan final otomatis oleh AI.
- Seluruh metrik ditarik langsung dari database SQLite lokal (tanpa angka simulasi).
"""

from __future__ import annotations

from pathlib import Path
import sqlite3

import streamlit as st

from jigis_readiness_engine import (
    READINESS_WEIGHTS,
    calculate_readiness_score,
    fetch_dashboard_metrics,
    init_database,
)

BASE_DIR = Path(__file__).resolve().parent
DB_PATH = BASE_DIR / "jigis_governance.db"
SCHEMA_PATH = BASE_DIR / "jigis_audit_schema.sql"


def format_idr(value: float | int) -> str:
    return f"Rp {value:,.0f}".replace(",", ".")


def get_connection() -> sqlite3.Connection:
    return init_database(DB_PATH, SCHEMA_PATH)


def main() -> None:
    st.set_page_config(
        page_title="JIGIS v2.0 — Governance Dashboard (Read-Only)",
        layout="wide",
    )

    st.title("JPAIS Interdepartmental Governance Intelligence System (JIGIS) v2.0")
    st.caption(
        "Prototipe Read-Only | Human-in-Command Governance | "
        "Tidak ada eksekusi transaksi keuangan otomatis"
    )

    conn = get_connection()
    metrics = fetch_dashboard_metrics(conn)

    tab_dashboard, tab_readiness, tab_audit = st.tabs(
        [
            "1. Executive Governance Dashboard (12 Metrik)",
            "2. Financial Approval Readiness Score Engine",
            "3. Immutable Audit Trail (Read-Only)",
        ]
    )

    with tab_dashboard:
        st.subheader("Ringkasan Keuangan & Tata Kelola Terverifikasi")
        st.info(
            "Seluruh angka berasal langsung dari catatan basis data terverifikasi. "
            "Nilai Rp 0 / 0 menandakan belum ada transaksi aktual yang disetujui."
        )

        c1, c2, c3, c4, c5 = st.columns(5)
        c1.metric("1. Total Proposed Budget", format_idr(metrics.get("total_proposed_budget", 0)))
        c2.metric("2. Total Approved Budget", format_idr(metrics.get("total_approved_budget", 0)))
        c3.metric("3. Total Committed Budget", format_idr(metrics.get("total_committed_budget", 0)))
        c4.metric("4. Total Actual Expenditure", format_idr(metrics.get("total_actual_expenditure", 0)))
        c5.metric("5. Budget Remaining", format_idr(metrics.get("budget_remaining", 0)))

        st.divider()
        d1, d2, d3, d4 = st.columns(4)
        d1.metric("6. Pending Approvals (Stage 7)", int(metrics.get("pending_approvals", 0)))
        d2.metric("7. Returned Proposals", int(metrics.get("returned_proposals", 0)))
        d3.metric("8. Projects at Risk", int(metrics.get("projects_at_risk", 0)))
        d4.metric("9. Cross-Division Bottlenecks", int(metrics.get("cross_division_bottlenecks", 0)))

        e1, e2, e3 = st.columns(3)
        e1.metric(
            "10. Programme Delivery Status",
            f"{int(metrics.get('deliverables_completed', 0))} / {int(metrics.get('deliverables_planned', 0))}",
        )
        e2.metric(
            "11. Financial Accountability Status",
            f"{int(metrics.get('projects_closed_accountable', 0))} Proyek Ditutup (Stage 10)",
        )
        e3.metric(
            "12. Outstanding Corrective Actions",
            int(metrics.get("outstanding_corrective_actions", 0)),
        )

    with tab_readiness:
        st.subheader("Kalkulator Financial Approval Readiness Score (100 Poin)")
        st.warning(
            "Skor ini bersifat alat bantu administratif dan tidak menggantikan penilaian hukum (DIV-04), "
            "kewenangan otorisasi, atau keputusan pimpinan."
        )

        labels = {
            "strategic_alignment": "Kesesuaian strategi (Maks 15)",
            "need_clarity": "Kejelasan kebutuhan (Maks 10)",
            "business_process": "Business process (Maks 15)",
            "technical_feasibility": "Kelayakan teknis (Maks 10)",
            "cost_reasonableness": "Kewajaran biaya (Maks 15)",
            "outputs_and_outcomes": "Output dan outcome (Maks 15)",
            "legal_and_risk_compliance": "Legal dan risk compliance (Maks 10)",
            "document_completeness": "Kelengkapan dokumen (Maks 10)",
        }

        inputs: dict[str, int] = {}
        col_a, col_b = st.columns(2)
        for idx, (key, max_val) in enumerate(READINESS_WEIGHTS.items()):
            target_col = col_a if idx % 2 == 0 else col_b
            inputs[key] = target_col.slider(labels[key], min_value=0, max_value=max_val, value=0)

        result = calculate_readiness_score(inputs)
        st.metric("Total Readiness Score", f"{result.total_score} / 100", result.interpretation)

    with tab_audit:
        st.subheader("Log Audit Append-Only (`audit_trail`)")
        rows = conn.execute(
            "SELECT audit_id, event_timestamp, actor_id, actor_type, action_type, target_table, target_id, process_id "
            "FROM audit_trail ORDER BY audit_id DESC LIMIT 100"
        ).fetchall()
        if rows:
            st.dataframe([dict(r) for r in rows], use_container_width=True)
        else:
            st.write("Belum ada entri audit tercatat.")


if __name__ == "__main__":
    main()