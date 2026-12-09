-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1099)

import Spec

namespace Autoprize

theorem step_self (M : Nat → Nat → Nat → Nat) (secret tol now : Nat) (s : WhPipeState)
    (w : InboundWh) (h : w.eventId ∈ s.seen) : stepWhPipe M secret tol now s w = s := by
  have hc : s.seen.contains w.eventId = true := by
    rw [List.contains_iff_mem]
    exact h
  simp only [stepWhPipe, hc, Bool.not_true, Bool.and_false]
  rfl

def WhInv (M : Nat → Nat → Nat → Nat) (secret tol now : Nat) (s : WhPipeState) : Prop :=
  s.auditLog = s.seen ∧ noDupIds s.seen ∧
  (∀ w : InboundWh, w.eventId ∈ s.seen → stepWhPipe M secret tol now s w = s)

theorem wh_step (M : Nat → Nat → Nat → Nat) (secret tol now : Nat) (s : WhPipeState)
    (w : InboundWh) (ih : WhInv M secret tol now s) :
    WhInv M secret tol now (stepWhPipe M secret tol now s w) := by
  obtain ⟨h1, h2, h3⟩ := ih
  by_cases hcond :
      (decide (w.sig = M secret w.ts w.body) && decide (now ≤ w.ts + tol) &&
       decide (w.ts ≤ now + tol) && !(s.seen.contains w.eventId)) = true
  · rw [stepWhPipe, if_pos hcond]
    have htail : (!(s.seen.contains w.eventId)) = true := by
      have hh := hcond
      rw [Bool.and_eq_true] at hh
      exact hh.2
    have hnot : s.seen.contains w.eventId = false := by
      cases hc : s.seen.contains w.eventId <;> simp_all
    have hnin : w.eventId ∉ s.seen := by
      intro hm
      have hct : s.seen.contains w.eventId = true := by
        rwa [List.contains_iff_mem]
      rw [hct] at hnot
      exact absurd hnot (by decide)
    refine ⟨?_, ?_, ?_⟩
    · show w.eventId :: s.auditLog = w.eventId :: s.seen
      rw [h1]
    · show noDupIds (w.eventId :: s.seen)
      exact ⟨hnin, h2⟩
    · intro w' hw'
      show stepWhPipe M secret tol now
        { seen := w.eventId :: s.seen, auditLog := w.eventId :: s.auditLog } w'
        = { seen := w.eventId :: s.seen, auditLog := w.eventId :: s.auditLog }
      exact step_self M secret tol now _ w' hw'
  · rw [stepWhPipe, if_neg hcond]
    exact ⟨h1, h2, h3⟩

theorem wh_fold (M : Nat → Nat → Nat → Nat) (secret tol now : Nat) :
    ∀ (ws : List InboundWh) (s : WhPipeState),
      WhInv M secret tol now s →
      WhInv M secret tol now (ws.foldl (stepWhPipe M secret tol now) s)
  | [], s, h => h
  | w :: rest, s, h => by
    rw [List.foldl_cons]
    exact wh_fold M secret tol now rest _ (wh_step M secret tol now s w h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro M secret tol now ws
  dsimp only
  obtain ⟨h1, h2, h3⟩ := Autoprize.wh_fold M secret tol now ws
    { seen := [], auditLog := [] }
    (by refine ⟨rfl, trivial, ?_⟩; intro w hw; exact absurd hw (by simp))
  exact ⟨h1, h2, h3⟩
