-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #597)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem part_mono : ∀ (m1 m2 : Nat) (nr : List SigAlg) (r : SigAlg),
    m1 <= m2 → chainSigOk m2 nr r = true → chainSigOk m1 nr r = true := by
  intro m1 m2 nr r hle h
  unfold chainSigOk at h
  unfold chainSigOk
  rw [List.all_eq_true] at h
  rw [List.all_eq_true]
  intro x hx
  exact decide_eq_true (Nat.le_trans hle (of_decide_eq_true (h x hx)))

theorem part_root : ∀ (m : Nat) (nr : List SigAlg) (r1 r2 : SigAlg),
    chainSigOk m nr r1 = chainSigOk m nr r2 := by
  intro m nr r1 r2
  rfl

theorem part_member : ∀ (m : Nat) (nr : List SigAlg) (r a : SigAlg),
    chainSigOk m nr r = true → a ∈ nr → m <= algStrength a := by
  intro m nr r a h ha
  unfold chainSigOk at h
  rw [List.all_eq_true] at h
  exact of_decide_eq_true (h a ha)

end AutoprizeSolution

theorem solution : Statement :=
  ⟨AutoprizeSolution.part_mono, AutoprizeSolution.part_root, AutoprizeSolution.part_member⟩
