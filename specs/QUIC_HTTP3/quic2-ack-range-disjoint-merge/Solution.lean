-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1175)

import Spec
open Autoprize

def HeadLo (b : Nat) : List AckRange → Prop
  | [] => True
  | r :: _ => b < r.lo

theorem vr_cons (r : AckRange) (l : List AckRange) :
    validRanges (r :: l) ↔ r.lo ≤ r.hi ∧ HeadLo (r.hi + 1) l ∧ validRanges l := by
  cases l with
  | nil => simp [validRanges, HeadLo]
  | cons b t => exact Iff.rfl

theorem key (pn : Nat) : ∀ rs : List AckRange, validRanges rs →
    validRanges (insertPn pn rs) ∧ (∀ x, inRanges x (insertPn pn rs) ↔ x = pn ∨ inRanges x rs) ∧
    (∀ b, HeadLo b rs → b < pn → HeadLo b (insertPn pn rs)) := by
  intro rs
  induction rs with
  | nil =>
    intro _
    refine ⟨Nat.le_refl pn, fun x => ?_, fun b _ hb => hb⟩
    simp only [insertPn, inRanges, inRange, or_false]
    omega
  | cons r rs ih =>
    intro hv
    obtain ⟨h1, h2, h3⟩ := (vr_cons r rs).mp hv
    obtain ⟨i1, i2, i3⟩ := ih h3
    simp only [insertPn]
    by_cases cA : pn + 1 < r.lo
    · rw [if_pos cA]
      refine ⟨(vr_cons _ _).mpr ⟨Nat.le_refl _, by simp only [HeadLo]; omega, hv⟩, fun x => ?_, fun b _ hb => hb⟩
      simp only [inRanges, inRange]
      rcases Classical.em (inRanges x rs) with hx | hx <;>
        simp only [hx, or_true, or_false, iff_self, true_iff, iff_true] <;> omega
    · rw [if_neg cA]
      by_cases cB : pn + 1 = r.lo
      · rw [if_pos cB]
        refine ⟨(vr_cons _ _).mpr ⟨by dsimp only; omega, h2, h3⟩, fun x => ?_, fun b _ hb => hb⟩
        simp only [inRanges, inRange]
        rcases Classical.em (inRanges x rs) with hx | hx <;>
          simp only [hx, or_true, or_false, iff_self, true_iff, iff_true] <;> omega
      · rw [if_neg cB]
        by_cases cC : pn ≤ r.hi
        · rw [if_pos cC]
          refine ⟨hv, fun x => ?_, fun b hb _ => hb⟩
          simp only [inRanges, inRange]
          rcases Classical.em (inRanges x rs) with hx | hx <;>
            simp only [hx, or_true, or_false, iff_self, true_iff, iff_true] <;> omega
        · rw [if_neg cC]
          by_cases cD : pn = r.hi + 1
          · rw [if_pos cD]
            cases rs with
            | nil =>
              dsimp only
              refine ⟨by simp only [validRanges]; omega, fun x => ?_, fun b hb _ => hb⟩
              simp only [inRanges, inRange, or_false]
              omega
            | cons r2 rest =>
              dsimp only
              obtain ⟨g1, g2, g3⟩ := (vr_cons r2 rest).mp h3
              simp only [HeadLo] at h2
              by_cases cE : pn + 1 = r2.lo
              · rw [if_pos cE]
                refine ⟨(vr_cons _ _).mpr ⟨by dsimp only; omega, g2, g3⟩, fun x => ?_, fun b hb _ => hb⟩
                simp only [inRanges, inRange]
                rcases Classical.em (inRanges x rest) with hx | hx <;>
                  simp only [hx, or_true, or_false, iff_self, true_iff, iff_true] <;> omega
              · rw [if_neg cE]
                refine ⟨(vr_cons _ _).mpr ⟨by dsimp only; omega, by simp only [HeadLo]; omega, h3⟩,
                  fun x => ?_, fun b hb _ => hb⟩
                simp only [inRanges, inRange]
                rcases Classical.em (inRanges x rest) with hx | hx <;>
                  simp only [hx, or_true, or_false, iff_self, true_iff, iff_true] <;> omega
          · rw [if_neg cD]
            refine ⟨(vr_cons _ _).mpr ⟨h1, i3 _ h2 (by omega), i1⟩, fun x => ?_, fun b hb _ => hb⟩
            simp only [inRanges]
            rw [i2 x]
            rcases Classical.em (inRanges x rs) with hx | hx <;>
              simp only [hx, or_true, or_false, iff_self, true_iff, iff_true, inRange] <;> omega

theorem solution : Autoprize.Statement := by
  intro rs pn hv
  have ⟨a, b, _⟩ := key pn rs hv
  exact ⟨a, b⟩
