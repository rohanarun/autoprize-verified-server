-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1077)

import Spec

namespace Autoprize

theorem visible_committed (snap : Nat) (v : RowVersion) (h : visibleAt snap v = true) :
    v.committed = true := by
  dsimp only [visibleAt] at h
  rw [Bool.and_eq_true] at h
  exact h.1

theorem visible_le (snap : Nat) (v : RowVersion) (h : visibleAt snap v = true) :
    v.commitTs ≤ snap := by
  dsimp only [visibleAt] at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem read_some : ∀ (vs : List RowVersion) (snap : Nat) (v : RowVersion),
    readSnapshot snap vs = some v → v ∈ vs ∧ v.committed = true ∧ v.commitTs ≤ snap
  | [], snap, v, h => by simp only [readSnapshot] at h; exact absurd h (by simp)
  | v0 :: rest, snap, v, h => by
      by_cases hv : visibleAt snap v0 = true
      · rw [readSnapshot, if_pos hv] at h
        injection h with heq
        subst heq
        exact ⟨by simp, visible_committed snap v0 hv, visible_le snap v0 hv⟩
      · rw [readSnapshot, if_neg hv] at h
        obtain ⟨hm, hc, ht⟩ := read_some rest snap v h
        exact ⟨List.mem_cons_of_mem v0 hm, hc, ht⟩

theorem read_none : ∀ (vs : List RowVersion) (snap : Nat),
    readSnapshot snap vs = none → ∀ v, v ∈ vs → v.committed = false ∨ snap < v.commitTs
  | [], snap, _, v, hv => by simp at hv
  | v0 :: rest, snap, h, v, hv => by
      by_cases hvis : visibleAt snap v0 = true
      · rw [readSnapshot, if_pos hvis] at h
        exact absurd h (by simp)
      · rw [readSnapshot, if_neg hvis] at h
        rcases List.mem_cons.mp hv with heq | hin
        · rw [heq]
          dsimp only [visibleAt] at hvis
          by_cases hc : v0.committed = true
          · right
            rw [hc, Bool.true_and] at hvis
            have hdf : decide (v0.commitTs ≤ snap) = false := by
              cases hd : decide (v0.commitTs ≤ snap) with
              | true => exact absurd hd hvis
              | false => rfl
            exact Nat.lt_of_not_le (of_decide_eq_false hdf)
          · left
            cases hcv : v0.committed with
            | true => rw [hcv] at hc; exact absurd rfl hc
            | false => rfl
        · exact read_none rest snap h v hin

end Autoprize

theorem solution : Autoprize.Statement := by
  intro snapTs vs
  exact ⟨fun v h => Autoprize.read_some vs snapTs v h, fun h v hv => Autoprize.read_none vs snapTs h v hv⟩
