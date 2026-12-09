-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1101)

import Spec

namespace Autoprize

theorem fold_db (l : List TxEvent) (m : AtomicAuditState) :
    (l.foldl stepAtomicAudit m).dbVersion = m.dbVersion + countCommits l := by
  induction l generalizing m with
  | nil => simp [countCommits]
  | cons e es ih =>
    show (es.foldl stepAtomicAudit (stepAtomicAudit m e)).dbVersion
        = m.dbVersion + countCommits (e :: es)
    rw [ih (stepAtomicAudit m e)]
    cases e <;> simp [stepAtomicAudit, countCommits] <;> omega

theorem fold_log (l : List TxEvent) (m : AtomicAuditState) :
    (l.foldl stepAtomicAudit m).auditLog.length = m.auditLog.length + countCommits l := by
  induction l generalizing m with
  | nil => simp [countCommits]
  | cons e es ih =>
    show (es.foldl stepAtomicAudit (stepAtomicAudit m e)).auditLog.length
        = m.auditLog.length + countCommits (e :: es)
    rw [ih (stepAtomicAudit m e)]
    cases e <;> simp [stepAtomicAudit, countCommits, List.length_cons] <;> omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro evs
  have hdb : (Autoprize.runAtomicAudit evs).dbVersion = Autoprize.countCommits evs := by
    have h := Autoprize.fold_db evs { dbVersion := 0, auditLog := [] }
    simpa [Autoprize.runAtomicAudit] using h
  have hlog : (Autoprize.runAtomicAudit evs).auditLog.length = Autoprize.countCommits evs := by
    have h := Autoprize.fold_log evs { dbVersion := 0, auditLog := [] }
    simpa [Autoprize.runAtomicAudit] using h
  exact ⟨by rw [hlog, hdb], hdb⟩
