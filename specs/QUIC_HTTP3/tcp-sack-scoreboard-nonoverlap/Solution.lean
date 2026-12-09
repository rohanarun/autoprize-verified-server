-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1200)

import Spec
open Autoprize

def HeadLo (h : Nat) : List SackBlock → Prop
  | [] => True
  | b :: _ => h < b.lo

theorem hl_mono (h h' : Nat) (l : List SackBlock) (hle : h ≤ h') (hh : HeadLo h' l) : HeadLo h l := by
  cases l with
  | nil => trivial
  | cons b t => simp only [HeadLo] at hh ⊢; omega

theorem vr_cons (b : SackBlock) (l : List SackBlock) :
    validScoreboard (b :: l) ↔ b.lo < b.hi ∧ HeadLo b.hi l ∧ validScoreboard l := by
  cases l with
  | nil => simp [validScoreboard, HeadLo]
  | cons c t => exact Iff.rfl

theorem key : ∀ sb : List SackBlock, validScoreboard sb → ∀ blk : SackBlock, blk.lo < blk.hi →
    validScoreboard (insertBlock blk sb) ∧
    (∀ x, inScoreboard x (insertBlock blk sb) ↔ inBlock x blk ∨ inScoreboard x sb) ∧
    (∀ h, HeadLo h sb → h < blk.lo → HeadLo h (insertBlock blk sb)) := by
  intro sb
  induction sb with
  | nil =>
    intro _ blk hb
    refine ⟨hb, fun x => ?_, fun h _ hh => hh⟩
    simp only [insertBlock]
    exact Iff.rfl
  | cons b bs ih =>
    intro hv blk hb
    obtain ⟨h1, h2, h3⟩ := (vr_cons b bs).mp hv
    simp only [insertBlock]
    by_cases c1 : blk.hi < b.lo
    · rw [if_pos c1]
      exact ⟨(vr_cons _ _).mpr ⟨hb, c1, hv⟩, fun x => Iff.rfl, fun h _ hh => hh⟩
    · rw [if_neg c1]
      by_cases c2 : b.hi < blk.lo
      · rw [if_pos c2]
        obtain ⟨i1, i2, i3⟩ := ih h3 blk hb
        refine ⟨(vr_cons _ _).mpr ⟨h1, i3 _ h2 c2, i1⟩, fun x => ?_, fun h hh _ => hh⟩
        simp only [inScoreboard]
        rw [i2 x]
        rcases Classical.em (inScoreboard x bs) with hx | hx <;>
          simp only [hx, or_true, or_false, iff_self, true_iff, iff_true, inBlock] <;> omega
      · rw [if_neg c2]
        have hb' : (({ lo := min blk.lo b.lo, hi := max blk.hi b.hi } : SackBlock)).lo <
            (({ lo := min blk.lo b.lo, hi := max blk.hi b.hi } : SackBlock)).hi := by
          dsimp only; omega
        obtain ⟨i1, i2, i3⟩ := ih h3 _ hb'
        refine ⟨i1, fun x => ?_, fun h hh hlt => ?_⟩
        · rw [i2 x]
          simp only [inScoreboard]
          rcases Classical.em (inScoreboard x bs) with hx | hx <;>
            simp only [hx, or_true, or_false, iff_self, true_iff, iff_true, inBlock] <;> omega
        · simp only [HeadLo] at hh
          exact i3 h (hl_mono h b.hi bs (by omega) h2) (by dsimp only; omega)

theorem solution : Autoprize.Statement := by
  intro sb blk hv hb
  have ⟨a, b, _⟩ := key sb hv blk hb
  exact ⟨a, b⟩
