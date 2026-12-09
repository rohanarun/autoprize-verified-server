-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #587)

import Spec
open Autoprize

theorem aki_compose :
    ∀ (xs ys : List KeyIdCert) (mid : KeyIdCert),
      akiLinked (xs ++ [mid]) → akiLinked (mid :: ys) → akiLinked (xs ++ mid :: ys)
  | [], _, _, _, h2 => by
      show akiLinked (_ :: _)
      exact h2
  | [x], ys, mid, h1, h2 => by
      have h : x.aki = mid.ski ∧ akiLinked [mid] := h1
      show x.aki = mid.ski ∧ akiLinked (mid :: ys)
      exact ⟨h.1, h2⟩
  | x :: y :: rest, ys, mid, h1, h2 => by
      have h : x.aki = y.ski ∧ akiLinked ((y :: rest) ++ [mid]) := h1
      show x.aki = y.ski ∧ akiLinked ((y :: rest) ++ mid :: ys)
      exact ⟨h.1, aki_compose (y :: rest) ys mid h.2 h2⟩

theorem solution : Statement := by
  intro xs ys mid h1 h2
  exact aki_compose xs ys mid h1 h2
