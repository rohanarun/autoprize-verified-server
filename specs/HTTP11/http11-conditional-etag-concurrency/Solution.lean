-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #305)

import Spec
open Autoprize

def EtagStoreInv (s : StoreState) : Prop :=
  s.commits.length = s.version ∧
  (∀ c ∈ s.commits, c.2 = c.1 + 1 ∧ c.2 ≤ s.version) ∧
  (s.commits.map Prod.snd).Nodup

theorem etagInv_base : EtagStoreInv ({ version := 0, commits := [] } : StoreState) := by
  unfold EtagStoreInv
  simp

theorem etagInv_condWrite (s : StoreState) (e : Nat) (he : e = s.version) (h : EtagStoreInv s) :
    EtagStoreInv ({ version := s.version + 1, commits := (e, s.version + 1) :: s.commits } : StoreState) := by
  unfold EtagStoreInv at h ⊢
  try dsimp only
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · simp [h1]
  · intro c hc
    rw [List.mem_cons] at hc
    rcases hc with hc | hc
    · subst hc
      simp [he]
    · obtain ⟨ha, hb⟩ := h2 c hc
      exact ⟨ha, by omega⟩
  · rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, h3⟩
    intro hm
    rw [List.mem_map] at hm
    obtain ⟨c, hc, hcv⟩ := hm
    obtain ⟨_, hb⟩ := h2 c hc
    have h5 : c.2 = s.version + 1 := hcv
    omega

theorem etagInv_step {s s' : StoreState} (hs : Step s s') (h : EtagStoreInv s) : EtagStoreInv s' := by
  cases hs with
  | condWrite e he => exact etagInv_condWrite _ e he h
  | rejectStale _ _ => exact h

theorem etagInv_reachable (s : StoreState) (h : Reachable s) : EtagStoreInv s := by
  induction h with
  | base => exact etagInv_base
  | step _ hs ih => exact etagInv_step hs ih

theorem solution : Statement := by
  unfold Statement
  intro s h
  exact etagInv_reachable s h
