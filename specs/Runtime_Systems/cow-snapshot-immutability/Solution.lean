-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #136)

import Spec
open Autoprize

namespace AutoprizeCoW

def Inv (s : State) : Prop :=
  (∀ p b, s.liveMap p = some b → b < s.nextBlock) ∧
  (∀ m ∈ s.snaps, ∀ p b, m p = some b → b < s.nextBlock)

theorem inv_init : Inv initState := by
  unfold Inv
  refine ⟨?_, ?_⟩
  · intro p b h
    have h' : (none : Option Nat) = some b := h
    cases h'
  · intro m hm
    have hm' : m ∈ ([] : List (Nat → Option Nat)) := hm
    cases hm'

theorem inv_step {s s' : State} (h : Step s s') (hi : Inv s) : Inv s' := by
  cases h with
  | cowWrite pg val =>
    unfold Inv at hi ⊢
    obtain ⟨h1, h2⟩ := hi
    refine ⟨?_, ?_⟩
    · intro p b hp
      have hp' : (if p = pg then some s.nextBlock else s.liveMap p) = some b := hp
      show b < s.nextBlock + 1
      by_cases hpg : p = pg
      · rw [if_pos hpg] at hp'
        have e : s.nextBlock = b := Option.some.inj hp'
        omega
      · rw [if_neg hpg] at hp'
        have := h1 p b hp'
        omega
    · intro m hm p b hp
      have hm' : m ∈ s.snaps := hm
      have := h2 m hm' p b hp
      show b < s.nextBlock + 1
      omega
  | takeSnap =>
    unfold Inv at hi ⊢
    obtain ⟨h1, h2⟩ := hi
    refine ⟨fun p b hp => h1 p b hp, ?_⟩
    intro m hm p b hp
    have hm' : m ∈ s.liveMap :: s.snaps := hm
    rcases List.mem_cons.mp hm' with heq | hm''
    · subst heq
      exact h1 p b hp
    · exact h2 m hm'' p b hp

theorem reach_inv {s : State} (h : Reachable s) : Inv s := by
  induction h with
  | init => exact inv_init
  | step _ hst ih => exact inv_step hst ih

theorem step_mono {s s' : State} (h : Step s s') :
    s.nextBlock ≤ s'.nextBlock ∧ ∀ b, b < s.nextBlock → s'.blocks b = s.blocks b := by
  cases h with
  | cowWrite pg val =>
    refine ⟨?_, ?_⟩
    · show s.nextBlock ≤ s.nextBlock + 1
      omega
    · intro b hb
      show (if b = s.nextBlock then val else s.blocks b) = s.blocks b
      have hne : ¬ b = s.nextBlock := by omega
      rw [if_neg hne]
  | takeSnap =>
    exact ⟨Nat.le_refl _, fun _ _ => rfl⟩

theorem multi_mono {s s' : State} (h : MultiStep s s') :
    s.nextBlock ≤ s'.nextBlock ∧ ∀ b, b < s.nextBlock → s'.blocks b = s.blocks b := by
  induction h with
  | refl s => exact ⟨Nat.le_refl _, fun _ _ => rfl⟩
  | step hab _ ih =>
    obtain ⟨h1, h2⟩ := step_mono hab
    obtain ⟨h3, h4⟩ := ih
    refine ⟨Nat.le_trans h1 h3, ?_⟩
    intro b hb
    rw [h4 b (Nat.lt_of_lt_of_le hb h1), h2 b hb]

end AutoprizeCoW

open AutoprizeCoW in
theorem solution : Statement := by
  intro s s' hr hm snap hsnap pg
  have hi := (reach_inv hr).2 snap hsnap
  obtain ⟨_, hb⟩ := multi_mono hm
  cases hs : snap pg with
  | none => simp [readMap, hs]
  | some blk => simp [readMap, hs, hb blk (hi pg blk hs)]
