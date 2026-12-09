-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #408)

import Spec
open Autoprize

theorem chain_key (H : Nat -> Nat -> Nat)
    (hinj : ∀ h1 e1 h2 e2, H h1 e1 = H h2 e2 -> h1 = h2 ∧ e1 = e2) :
    ∀ (l1 l2 : List Nat) (s1 s2 : Nat), l1.length = l2.length →
      chainDigest H s1 l1 = chainDigest H s2 l2 → s1 = s2 ∧ l1 = l2 := by
  intro l1
  induction l1 with
  | nil =>
    intro l2 s1 s2 hl hd
    cases l2 with
    | nil =>
      simp only [chainDigest] at hd
      exact ⟨hd, rfl⟩
    | cons b bs => simp at hl
  | cons a as ih =>
    intro l2 s1 s2 hl hd
    cases l2 with
    | nil => simp at hl
    | cons b bs =>
      simp only [chainDigest] at hd
      simp only [List.length_cons] at hl
      have ⟨h1, h2⟩ := ih bs (H s1 a) (H s2 b) (by omega) hd
      have ⟨h3, h4⟩ := hinj _ _ _ _ h1
      subst h3 h4 h2
      exact ⟨rfl, rfl⟩

theorem solution : Statement := by
  intro H hinj seed log1 log2 hl hd
  exact (chain_key H hinj log1 log2 seed seed hl hd).2
