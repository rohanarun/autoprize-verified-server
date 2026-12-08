-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #267)

import Spec
open Autoprize

theorem peel_skip (t : Nat → Bool) : ∀ (l rest : List Nat), (∀ p ∈ l, t p = true) →
    peelTrustedRev t (l ++ rest) = peelTrustedRev t rest := by
  intro l
  induction l with
  | nil => intros; rfl
  | cons a l ih =>
    intro rest h
    simp only [List.cons_append, peelTrustedRev]
    rw [if_pos (h a (by simp))]
    exact ih rest (fun p hp => h p (by simp [hp]))

theorem solution : Autoprize.Statement := by
  intro t spoofed proxies rc hrc hp
  unfold extractClientIp
  have e : (spoofed ++ rc :: proxies).reverse = proxies.reverse ++ (rc :: spoofed.reverse) := by simp
  rw [e, peel_skip t _ _ (fun p h => hp p (List.mem_reverse.mp h))]
  simp [peelTrustedRev, hrc]
