-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1070)

import Spec

namespace Autoprize

def MigInv (pid : Nat) (s : QuicMigState) : Prop :=
  s.principalId = pid ∧ s.activeAddr ∈ s.validated

theorem mig_step (pid : Nat) (s : QuicMigState) (op : QuicMigOp) (ih : MigInv pid s) :
    MigInv pid (stepQuicMig s op) := by
  obtain ⟨h1, h2⟩ := ih
  cases op with
  | startChallenge newAddr tok =>
    dsimp only [stepQuicMig]
    exact ⟨h1, h2⟩
  | recvResponse addr tok =>
    dsimp only [stepQuicMig]
    cases hp : s.pending with
    | none => exact ⟨h1, h2⟩
    | some pt =>
      obtain ⟨pAddr, pTok⟩ := pt
      dsimp only
      by_cases hc : (addr = pAddr && tok = pTok) = true
      · rw [if_pos hc]
        exact ⟨h1, List.mem_cons_self⟩
      · rw [if_neg hc]
        exact ⟨h1, h2⟩
  | dropChallenge =>
    dsimp only [stepQuicMig]
    exact ⟨h1, h2⟩

theorem mig_fold (pid initAddr : Nat) : ∀ (ops : List QuicMigOp) (s : QuicMigState),
    MigInv pid s → MigInv pid (ops.foldl stepQuicMig s)
  | [], s, h => h
  | op :: ops, s, h => by
    rw [List.foldl_cons]
    exact mig_fold pid initAddr ops _ (mig_step pid s op h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro pid initAddr ops
  dsimp only
  exact Autoprize.mig_fold pid initAddr ops _
    ⟨rfl, List.mem_cons_self⟩
