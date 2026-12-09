-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1146)

import Spec
open Autoprize

theorem step_inv (compute : Nat → Nat) (s : IdemStore) (key : Nat) (h1 : s.execCount = s.cache.length)
    (h2 : uniqueKeys s.cache) :
    (stepIdem compute s key).execCount = (stepIdem compute s key).cache.length ∧
    uniqueKeys (stepIdem compute s key).cache := by
  unfold stepIdem
  cases hl : lookupKey s.cache key with
  | some v => exact ⟨h1, h2⟩
  | none =>
    dsimp only
    exact ⟨by simp [h1], hl, h2⟩

theorem fl (compute : Nat → Nat) : ∀ (keys : List Nat) (s : IdemStore), s.execCount = s.cache.length →
    uniqueKeys s.cache →
    (keys.foldl (stepIdem compute) s).execCount = (keys.foldl (stepIdem compute) s).cache.length ∧
    uniqueKeys (keys.foldl (stepIdem compute) s).cache := by
  intro keys
  induction keys with
  | nil => intro s h1 h2; exact ⟨h1, h2⟩
  | cons k ks ih =>
    intro s h1 h2
    simp only [List.foldl_cons]
    have ⟨a, b⟩ := step_inv compute s k h1 h2
    exact ih _ a b

theorem solution : Autoprize.Statement := by
  intro compute keys
  dsimp only
  have ⟨a, b⟩ := fl compute keys ⟨[], 0⟩ rfl trivial
  refine ⟨a, b, ?_⟩
  intro k v hk
  unfold stepIdem
  rw [hk]
