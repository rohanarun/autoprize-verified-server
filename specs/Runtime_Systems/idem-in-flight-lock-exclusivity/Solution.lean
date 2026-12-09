-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1147)

import Spec
open Autoprize

def SlotInv (s : SlotState) : Prop :=
  (s.committedCount = 0 ∧ (s.phase = .empty ∨ s.phase = .inFlight)) ∨
  (s.committedCount = 1 ∧ ∃ r, s.phase = .done r)

theorem step_inv (s : SlotState) (e : SlotEvent) (h : SlotInv s) : SlotInv (stepSlot s e) := by
  rcases s with ⟨ph, c⟩
  cases ph <;> cases e <;> simp_all [SlotInv, stepSlot]

theorem fold_inv : ∀ (evs : List SlotEvent) (s : SlotState), SlotInv s → SlotInv (evs.foldl stepSlot s) := by
  intro evs
  induction evs with
  | nil => intro s h; exact h
  | cons e es ih =>
    intro s h
    simp only [List.foldl_cons]
    exact ih _ (step_inv s e h)

theorem done_fix (r c : Nat) (e : SlotEvent) :
    stepSlot { phase := .done r, committedCount := c } e = { phase := .done r, committedCount := c } := by
  cases e <;> rfl

theorem part2 (r c : Nat) : ∀ evs, runSlot evs { phase := .done r, committedCount := c } =
    { phase := .done r, committedCount := c } := by
  intro evs
  induction evs with
  | nil => rfl
  | cons e es ih =>
    simp only [runSlot, List.foldl_cons, done_fix] at ih ⊢
    exact ih

theorem solution : Autoprize.Statement := by
  refine ⟨?_, part2⟩
  intro evs
  dsimp only
  unfold runSlot
  have h := fold_inv evs { phase := .empty, committedCount := 0 } (Or.inl ⟨rfl, Or.inl rfl⟩)
  rcases h with ⟨h1, _⟩ | ⟨h1, h2⟩
  · exact ⟨by omega, fun h => by omega⟩
  · exact ⟨by omega, fun _ => h2⟩
