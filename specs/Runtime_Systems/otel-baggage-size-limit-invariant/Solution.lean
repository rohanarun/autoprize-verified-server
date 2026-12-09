-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #883)

import Spec
open Autoprize

namespace Autoprize

theorem add_maxEntries (s : BaggageState) (i : BaggageItem) :
    (addBaggage s i).maxEntries = s.maxEntries := by
  unfold addBaggage
  split <;> rfl

theorem add_maxBytes (s : BaggageState) (i : BaggageItem) :
    (addBaggage s i).maxBytes = s.maxBytes := by
  unfold addBaggage
  split <;> rfl

theorem add_inv (s : BaggageState) (i : BaggageItem)
    (h1 : s.items.length ≤ s.maxEntries)
    (h2 : s.usedBytes ≤ s.maxBytes)
    (h3 : s.usedBytes = sumBytes s.items) :
    (addBaggage s i).items.length ≤ (addBaggage s i).maxEntries ∧
    (addBaggage s i).usedBytes ≤ (addBaggage s i).maxBytes ∧
    (addBaggage s i).usedBytes = sumBytes (addBaggage s i).items := by
  unfold addBaggage
  split
  · rename_i hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨ha, hb⟩ := hc
    refine ⟨?_, ?_, ?_⟩
    · show (i :: s.items).length ≤ s.maxEntries
      simp only [List.length_cons]
      omega
    · show s.usedBytes + i.byteLen ≤ s.maxBytes
      omega
    · show s.usedBytes + i.byteLen = sumBytes (i :: s.items)
      simp only [sumBytes]
      omega
  · exact ⟨h1, h2, h3⟩

theorem fold_inv : ∀ (l : List BaggageItem) (s : BaggageState),
    s.items.length ≤ s.maxEntries →
    s.usedBytes ≤ s.maxBytes →
    s.usedBytes = sumBytes s.items →
    (l.foldl addBaggage s).maxEntries = s.maxEntries ∧
    (l.foldl addBaggage s).maxBytes = s.maxBytes ∧
    (l.foldl addBaggage s).items.length ≤ (l.foldl addBaggage s).maxEntries ∧
    (l.foldl addBaggage s).usedBytes ≤ (l.foldl addBaggage s).maxBytes ∧
    (l.foldl addBaggage s).usedBytes = sumBytes (l.foldl addBaggage s).items := by
  intro l
  induction l with
  | nil =>
    intro s h1 h2 h3
    exact ⟨rfl, rfl, h1, h2, h3⟩
  | cons a l ih =>
    intro s h1 h2 h3
    obtain ⟨g1, g2, g3⟩ := add_inv s a h1 h2 h3
    obtain ⟨e, b, k1, k2, k3⟩ := ih (addBaggage s a) g1 g2 g3
    refine ⟨?_, ?_, k1, k2, k3⟩
    · show (l.foldl addBaggage (addBaggage s a)).maxEntries = s.maxEntries
      rw [e, add_maxEntries]
    · show (l.foldl addBaggage (addBaggage s a)).maxBytes = s.maxBytes
      rw [b, add_maxBytes]

end Autoprize

theorem solution : Statement := by
  intro M B l
  obtain ⟨e, b, k1, k2, k3⟩ := fold_inv l
    { maxEntries := M, maxBytes := B, items := [], usedBytes := 0 }
    (Nat.zero_le _) (Nat.zero_le _) rfl
  rw [e] at k1
  rw [b] at k2
  exact ⟨k1, k2, k3⟩
