-- JIGIS v2.0 — Skema Basis Data Tata Kelola & Audit Trail Append-Only (SQLite)
-- Kompatibel untuk migrasi ke PostgreSQL 16 (jpais-postgres) pada Tahap 2.
-- Catatan: Tidak ada modul eksekusi pembayaran otomatis.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS divisions (
    division_code TEXT PRIMARY KEY,
    division_name TEXT NOT NULL,
    mandate_summary TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS proposals (
    proposal_id TEXT PRIMARY KEY,
    process_id TEXT NOT NULL,
    programme_code TEXT NOT NULL,
    programme_name TEXT NOT NULL,
    proposing_division TEXT NOT NULL REFERENCES divisions(division_code),
    project_owner TEXT NOT NULL,
    strategic_priority TEXT NOT NULL,
    current_stage INTEGER NOT NULL CHECK (current_stage BETWEEN 1 AND 10),
    status TEXT NOT NULL CHECK (status IN ('DRAFT', 'SUBMITTED', 'IN_REVIEW', 'RETURNED_FOR_REVISION', 'APPROVED', 'APPROVED_WITH_CONDITIONS', 'REJECTED', 'CLOSED')),
    decision TEXT CHECK (decision IN ('APPROVED', 'APPROVED_WITH_CONDITIONS', 'RETURNED_FOR_REVISION', 'REJECTED')),
    decision_by TEXT,
    decision_role TEXT,
    decision_at TEXT,
    decision_conditions TEXT,
    proposed_budget_idr REAL NOT NULL DEFAULT 0 CHECK (proposed_budget_idr >= 0),
    created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS budget_items (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    item_name TEXT NOT NULL,
    volume REAL NOT NULL CHECK (volume >= 0),
    unit_price_idr REAL NOT NULL CHECK (unit_price_idr >= 0),
    frequency INTEGER NOT NULL DEFAULT 1 CHECK (frequency >= 1),
    cost_basis TEXT NOT NULL,
    funding_source TEXT NOT NULL,
    is_recurring INTEGER NOT NULL DEFAULT 0 CHECK (is_recurring IN (0, 1)),
    maintenance_cost_idr REAL NOT NULL DEFAULT 0 CHECK (maintenance_cost_idr >= 0)
);

CREATE TABLE IF NOT EXISTS review_comments (
    comment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    reviewing_division TEXT NOT NULL REFERENCES divisions(division_code),
    comment_type TEXT NOT NULL CHECK (comment_type IN ('TECHNICAL', 'FINANCIAL', 'OPERATIONAL', 'LEGAL', 'STRATEGIC', 'RISK')),
    comment_text TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('ACCEPTED', 'REVISED', 'REJECTED', 'PENDING')),
    due_date TEXT,
    created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS readiness_assessments (
    assessment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    strategic_alignment INTEGER NOT NULL CHECK (strategic_alignment BETWEEN 0 AND 15),
    need_clarity INTEGER NOT NULL CHECK (need_clarity BETWEEN 0 AND 10),
    business_process INTEGER NOT NULL CHECK (business_process BETWEEN 0 AND 15),
    technical_feasibility INTEGER NOT NULL CHECK (technical_feasibility BETWEEN 0 AND 10),
    cost_reasonableness INTEGER NOT NULL CHECK (cost_reasonableness BETWEEN 0 AND 15),
    outputs_and_outcomes INTEGER NOT NULL CHECK (outputs_and_outcomes BETWEEN 0 AND 15),
    legal_and_risk_compliance INTEGER NOT NULL CHECK (legal_and_risk_compliance BETWEEN 0 AND 10),
    document_completeness INTEGER NOT NULL CHECK (document_completeness BETWEEN 0 AND 10),
    total_score INTEGER NOT NULL CHECK (total_score BETWEEN 0 AND 100),
    interpretation TEXT NOT NULL,
    assessed_by TEXT NOT NULL,
    assessed_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS approved_budgets (
    budget_id TEXT PRIMARY KEY,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    programme_code TEXT NOT NULL,
    budget_owner TEXT NOT NULL,
    funding_source TEXT NOT NULL,
    locked_amount_idr REAL NOT NULL CHECK (locked_amount_idr >= 0),
    approval_conditions TEXT,
    status TEXT NOT NULL CHECK (status IN ('LOCKED', 'AMENDED', 'CLOSED')),
    approved_by TEXT NOT NULL,
    approved_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS procurement_commitments (
    commitment_id TEXT PRIMARY KEY,
    budget_id TEXT NOT NULL REFERENCES approved_budgets(budget_id),
    process_id TEXT NOT NULL,
    vendor_or_channel TEXT NOT NULL,
    committed_amount_idr REAL NOT NULL CHECK (committed_amount_idr >= 0),
    status TEXT NOT NULL CHECK (status IN ('PO_ISSUED', 'RECEIVED', 'CANCELLED')),
    authorised_by TEXT NOT NULL,
    authorised_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id TEXT PRIMARY KEY,
    budget_id TEXT NOT NULL REFERENCES approved_budgets(budget_id),
    commitment_id TEXT REFERENCES procurement_commitments(commitment_id),
    process_id TEXT NOT NULL,
    amount_idr REAL NOT NULL CHECK (amount_idr >= 0),
    evidence_ref TEXT NOT NULL,
    verified INTEGER NOT NULL DEFAULT 0 CHECK (verified IN (0, 1)),
    verified_by TEXT,
    recorded_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS deliverables (
    deliverable_id TEXT PRIMARY KEY,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    title TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'DELAYED'))
);

CREATE TABLE IF NOT EXISTS risk_register (
    risk_id TEXT PRIMARY KEY,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    risk_description TEXT NOT NULL,
    severity TEXT NOT NULL CHECK (severity IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    mitigation_plan TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('OPEN', 'MITIGATED', 'CLOSED'))
);

CREATE TABLE IF NOT EXISTS corrective_actions (
    action_id TEXT PRIMARY KEY,
    proposal_id TEXT NOT NULL REFERENCES proposals(proposal_id),
    finding_summary TEXT NOT NULL,
    owner_division TEXT NOT NULL REFERENCES divisions(division_code),
    status TEXT NOT NULL CHECK (status IN ('OPEN', 'IN_PROGRESS', 'CLOSED'))
);

CREATE TABLE IF NOT EXISTS project_closures (
    closure_id TEXT PRIMARY KEY,
    proposal_id TEXT NOT NULL UNIQUE REFERENCES proposals(proposal_id),
    final_financial_report_ref TEXT NOT NULL,
    completion_report_ref TEXT NOT NULL,
    output_verification_ref TEXT NOT NULL,
    lessons_learned_ref TEXT NOT NULL,
    asset_data_handover_ref TEXT NOT NULL,
    final_accountability_ref TEXT NOT NULL,
    closed_by TEXT NOT NULL,
    closed_at TEXT NOT NULL
);

-- ============================================================================
-- TABEL AUDIT TRAIL APPEND-ONLY (TIDAK DAPAT DIUBAH ATAU DIHAPUS DIAM-DIAM)
-- ============================================================================
CREATE TABLE IF NOT EXISTS audit_trail (
    audit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_timestamp TEXT NOT NULL DEFAULT (datetime('now')),
    actor_id TEXT NOT NULL,
    actor_type TEXT NOT NULL CHECK (actor_type IN ('HUMAN', 'AI_AGENT', 'SYSTEM')),
    action_type TEXT NOT NULL,
    target_table TEXT NOT NULL,
    target_id TEXT NOT NULL,
    previous_state_json TEXT,
    new_state_json TEXT NOT NULL,
    process_id TEXT
);

CREATE TRIGGER IF NOT EXISTS prevent_audit_update
BEFORE UPDATE ON audit_trail
BEGIN
    SELECT RAISE(ABORT, 'JIGIS_AUDIT_IMMUTABLE: UPDATE on audit_trail is strictly forbidden.');
END;

CREATE TRIGGER IF NOT EXISTS prevent_audit_delete
BEFORE DELETE ON audit_trail
BEGIN
    SELECT RAISE(ABORT, 'JIGIS_AUDIT_IMMUTABLE: DELETE on audit_trail is strictly forbidden.');
END;

-- ============================================================================
-- VIEW DASHBOARD EKSEKUTIF (12 KOMPONEN TERVERIFIKASI)
-- ============================================================================
CREATE VIEW IF NOT EXISTS v_governance_dashboard_metrics AS
SELECT
    COALESCE((SELECT SUM(proposed_budget_idr) FROM proposals WHERE status IN ('SUBMITTED', 'IN_REVIEW')), 0) AS total_proposed_budget,
    COALESCE((SELECT SUM(locked_amount_idr) FROM approved_budgets WHERE status = 'LOCKED'), 0) AS total_approved_budget,
    COALESCE((SELECT SUM(committed_amount_idr) FROM procurement_commitments WHERE status = 'PO_ISSUED'), 0) AS total_committed_budget,
    COALESCE((SELECT SUM(amount_idr) FROM transactions WHERE verified = 1), 0) AS total_actual_expenditure,
    COALESCE((SELECT SUM(locked_amount_idr) FROM approved_budgets WHERE status = 'LOCKED'), 0)
      - COALESCE((SELECT SUM(amount_idr) FROM transactions WHERE verified = 1), 0) AS budget_remaining,
    (SELECT COUNT(*) FROM proposals WHERE current_stage = 7 AND decision IS NULL) AS pending_approvals,
    (SELECT COUNT(*) FROM proposals WHERE decision = 'RETURNED_FOR_REVISION') AS returned_proposals,
    (SELECT COUNT(DISTINCT proposal_id) FROM risk_register WHERE severity IN ('HIGH', 'CRITICAL') AND status = 'OPEN') AS projects_at_risk,
    (SELECT COUNT(*) FROM review_comments WHERE status = 'PENDING') AS cross_division_bottlenecks,
    (SELECT COUNT(*) FROM deliverables WHERE status = 'COMPLETED') AS deliverables_completed,
    (SELECT COUNT(*) FROM deliverables) AS deliverables_planned,
    (SELECT COUNT(*) FROM project_closures) AS projects_closed_accountable,
    (SELECT COUNT(*) FROM corrective_actions WHERE status != 'CLOSED') AS outstanding_corrective_actions;
