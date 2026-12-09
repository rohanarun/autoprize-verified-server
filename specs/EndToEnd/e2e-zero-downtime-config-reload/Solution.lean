-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1061)

import Spec

namespace Autoprize

def ReloadInv (s : ReloadState) : Prop :=
  (∀ p ∈ s.inFlight, p.2 ≤ s.activeGen) ∧
  (∀ r ∈ s.completed, r.startGen = r.endGen ∧ r.endGen ≤ s.activeGen)

theorem reload_step {s s' : ReloadState} (h : Step s s') (ih : ReloadInv s) : ReloadInv s' := by
  obtain ⟨h1, h2⟩ := ih
  cases h with
  | reloadCfg =>
    refine ⟨?_, ?_⟩
    · intro p hp
      have hp' := h1 p hp
      show p.2 ≤ s.activeGen + 1
      omega
    · intro r hr
      obtain ⟨a, b⟩ := h2 r hr
      refine ⟨a, ?_⟩
      show r.endGen ≤ s.activeGen + 1
      omega
  | startReq rid =>
    refine ⟨?_, ?_⟩
    · intro p hp
      simp only [List.mem_cons] at hp
      rcases hp with he | hm
      · subst he
        show s.activeGen ≤ s.activeGen
        exact Nat.le_refl _
      · show p.2 ≤ s.activeGen
        exact h1 p hm
    · intro r hr
      obtain ⟨a, b⟩ := h2 r hr
      exact ⟨a, b⟩
  | finishReq rid gen hmem =>
    refine ⟨?_, ?_⟩
    · intro p hp
      have hp' : p ∈ s.inFlight := List.mem_of_mem_erase hp
      exact h1 p hp'
    · intro r hr
      simp only [List.mem_cons] at hr
      rcases hr with he | hm
      · subst he
        exact ⟨rfl, h1 (rid, gen) hmem⟩
      · exact h2 r hm

end Autoprize

theorem solution : Autoprize.Statement := by
  intro s h
  induction h with
  | base =>
    refine ⟨?_, ?_⟩
    · intro p hp
      simp at hp
    · intro r hr
      simp at hr
  | step hs hstep ih => exact Autoprize.reload_step hstep ih
