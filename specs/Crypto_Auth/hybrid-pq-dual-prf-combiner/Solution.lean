-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #165)

import Spec
open Autoprize

theorem kdf_pair_inj (kdf : Nat → Nat → Nat)
    (hinj : ∀ a1 b1 a2 b2, kdf a1 b1 = kdf a2 b2 → a1 = a2 ∧ b1 = b2)
    (a1 b1 a2 b2 : Nat) (h : kdf a1 b1 = kdf a2 b2) : a1 = a2 ∧ b1 = b2 :=
  hinj a1 b1 a2 b2 h

theorem combine_unfold (kdf : Nat → Nat → Nat) (a b c d e f : Nat) :
    combine kdf ⟨a, b, c, d, e, f⟩ = kdf (kdf (kdf a b) (kdf c d)) (kdf e f) := rfl

theorem solution : Statement := by
  intro kdf hinj x y hxy
  cases x with
  | mk a b c d e f =>
  cases y with
  | mk a' b' c' d' e' f' =>
  have hxy' : kdf (kdf (kdf a b) (kdf c d)) (kdf e f)
      = kdf (kdf (kdf a' b') (kdf c' d')) (kdf e' f') := by
    have h1 := combine_unfold kdf a b c d e f
    have h2 := combine_unfold kdf a' b' c' d' e' f'
    rw [← h1, ← h2]
    exact hxy
  obtain ⟨h12, h3⟩ := kdf_pair_inj kdf hinj _ _ _ _ hxy'
  obtain ⟨h1, h2⟩ := kdf_pair_inj kdf hinj _ _ _ _ h12
  obtain ⟨ea, eb⟩ := kdf_pair_inj kdf hinj _ _ _ _ h1
  obtain ⟨ec, ed⟩ := kdf_pair_inj kdf hinj _ _ _ _ h2
  obtain ⟨ee, ef⟩ := kdf_pair_inj kdf hinj _ _ _ _ h3
  subst ea
  subst eb
  subst ec
  subst ed
  subst ee
  subst ef
  rfl
