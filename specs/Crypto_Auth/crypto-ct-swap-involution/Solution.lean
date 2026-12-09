-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #626)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem and_ff (x : UInt8) : x &&& 255 = x := by
  first
  | (simp; done)
  | (bv_decide; done)
  | (apply UInt8.toBitVec_inj.mp
     simp only [UInt8.toBitVec_and]
     bv_decide)
  | (apply UInt8.toBitVec_inj.mp
     simp
     done)
  | (apply UInt8.toBitVec_inj.mp
     simp
     bv_decide)
  | (apply UInt8.eq_of_toBitVec_eq
     simp
     bv_decide)
  | (grind; done)

theorem sel0 (x y : UInt8) : ctSelect 0x00 x y = y := by
  unfold ctSelect
  first
  | (simp; done)
  | (bv_decide; done)
  | (apply UInt8.toBitVec_inj.mp
     simp only [UInt8.toBitVec_or, UInt8.toBitVec_and, UInt8.toBitVec_not]
     bv_decide)
  | (apply UInt8.toBitVec_inj.mp
     simp
     bv_decide)
  | (simp [and_ff]; done)
  | (grind; done)

theorem selff (x y : UInt8) : ctSelect 0xff x y = x := by
  unfold ctSelect
  first
  | (simp [and_ff]; done)
  | (bv_decide; done)
  | (apply UInt8.toBitVec_inj.mp
     simp only [UInt8.toBitVec_or, UInt8.toBitVec_and, UInt8.toBitVec_not]
     bv_decide)
  | (apply UInt8.toBitVec_inj.mp
     simp
     bv_decide)
  | (simp
     exact and_ff x)
  | (grind; done)

theorem swap0 (a b : UInt8) : ctSwap 0x00 (a, b) = (a, b) := by
  unfold ctSwap
  rw [sel0, sel0]

theorem swapff (a b : UInt8) : ctSwap 0xff (a, b) = (b, a) := by
  unfold ctSwap
  rw [selff, selff]

end AutoprizeSolution

open AutoprizeSolution in
theorem solution : Statement := by
  intro mask a b
  refine ⟨swap0 a b, swapff a b, ?_⟩
  intro h
  rcases h with h | h
  · subst h
    rw [swap0, swap0]
  · subst h
    rw [swapff, swapff]
