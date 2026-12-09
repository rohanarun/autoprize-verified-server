-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #706)

import Spec
open Autoprize

theorem authzOk_iff (now : Nat) (a : Authz) :
    authzOk now a = true ↔ a.status = AuthzStatus.valid ∧ now < a.expires := by
  simp [authzOk]

theorem orderReady_iff (now : Nat) (as : List Authz) :
    orderReady now as = true ↔ ∀ a, a ∈ as → a.status = AuthzStatus.valid ∧ now < a.expires := by
  unfold orderReady
  rw [List.all_eq_true]
  constructor
  · intro h a ha
    exact (authzOk_iff now a).mp (h a ha)
  · intro h a ha
    exact (authzOk_iff now a).mpr (h a ha)

theorem orderReady_mono (t1 t2 : Nat) (as : List Authz) (hle : t1 ≤ t2)
    (h : orderReady t2 as = true) : orderReady t1 as = true := by
  rw [orderReady_iff] at h ⊢
  intro a ha
  obtain ⟨h1, h2⟩ := h a ha
  exact ⟨h1, by omega⟩

theorem solution : Statement :=
  ⟨orderReady_iff, orderReady_mono⟩
