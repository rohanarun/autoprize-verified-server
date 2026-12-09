-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #741)

import Spec
open Autoprize

def KInv (qMax : Nat) (s : KeyState) : Prop :=
  s.seq ≤ qMax ∧ allDistinct s.emitted ∧
  (∀ p ∈ s.emitted, p.2 < qMax) ∧
  (∀ p ∈ s.emitted, p.1 < s.epoch ∨ (p.1 = s.epoch ∧ p.2 < s.seq))

theorem allDistinct_cons (x : Nat × Nat) (xs : List (Nat × Nat))
    (h1 : ∀ y ∈ xs, x ≠ y) (h2 : allDistinct xs) : allDistinct (x :: xs) := by
  unfold allDistinct
  exact ⟨h1, h2⟩

theorem kinv_init (qMax : Nat) :
    KInv qMax { epoch := 0, seq := 0, emitted := [] } := by
  refine ⟨Nat.zero_le _, trivial, ?_, ?_⟩
  · intro p hp
    cases hp
  · intro p hp
    cases hp

theorem kinv_encrypt (qMax : Nat) (s : KeyState) (h : s.seq < qMax)
    (hi : KInv qMax s) :
    KInv qMax { epoch := s.epoch, seq := s.seq + 1, emitted := (s.epoch, s.seq) :: s.emitted } := by
  obtain ⟨_, h2, h3, h4⟩ := hi
  refine ⟨?_, ?_, ?_, ?_⟩
  · show s.seq + 1 ≤ qMax
    omega
  · show allDistinct ((s.epoch, s.seq) :: s.emitted)
    apply allDistinct_cons _ _ _ h2
    intro y hy heq
    have hy4 := h4 y hy
    subst heq
    simp at hy4
  · show ∀ p ∈ (s.epoch, s.seq) :: s.emitted, p.2 < qMax
    intro p hp
    rcases List.mem_cons.mp hp with hp | hp
    · subst hp
      exact h
    · exact h3 p hp
  · show ∀ p ∈ (s.epoch, s.seq) :: s.emitted,
      p.1 < s.epoch ∨ (p.1 = s.epoch ∧ p.2 < s.seq + 1)
    intro p hp
    rcases List.mem_cons.mp hp with hp | hp
    · subst hp
      right
      exact ⟨rfl, Nat.lt_succ_self _⟩
    · have hp4 := h4 p hp
      omega

theorem kinv_rotate (qMax : Nat) (s : KeyState) (hi : KInv qMax s) :
    KInv qMax { epoch := s.epoch + 1, seq := 0, emitted := s.emitted } := by
  obtain ⟨_, h2, h3, h4⟩ := hi
  refine ⟨Nat.zero_le _, h2, h3, ?_⟩
  show ∀ p ∈ s.emitted, p.1 < s.epoch + 1 ∨ (p.1 = s.epoch + 1 ∧ p.2 < 0)
  intro p hp
  have hp4 := h4 p hp
  omega

theorem kinv_step (qMax : Nat) (s1 s2 : KeyState) (hs : KeyStep qMax s1 s2)
    (hi : KInv qMax s1) : KInv qMax s2 := by
  cases hs with
  | encrypt h => exact kinv_encrypt qMax s1 h hi
  | rotate => exact kinv_rotate qMax s1 hi

theorem kinv_reach (qMax : Nat) (s : KeyState) (hr : KeyReach qMax s) :
    KInv qMax s := by
  induction hr with
  | init => exact kinv_init qMax
  | step _ hs ih => exact kinv_step qMax _ _ hs ih

theorem solution : Statement := by
  intro qMax s hr
  obtain ⟨h1, h2, h3, _⟩ := kinv_reach qMax s hr
  exact ⟨h1, h2, h3⟩
