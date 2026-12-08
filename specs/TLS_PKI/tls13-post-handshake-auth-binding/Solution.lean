-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #395)

import Spec
open Autoprize

namespace Autoprize

def PhaInv (s : PhaState) : Prop :=
  (∀ c ∈ s.pending, c < s.nextCtx) ∧
  (∀ c ∈ s.accepted, c < s.nextCtx) ∧
  (∀ c, c ∈ s.pending -> c ∉ s.accepted) ∧
  s.pending.Nodup ∧
  s.accepted.Nodup

theorem phaInv_base : PhaInv { nextCtx := 0, pending := [], accepted := [] } := by
  first
  | (refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp)
  | (simp [PhaInv])
  | grind [PhaInv]

theorem phaInv_send (s : PhaState) (h : PhaInv s) :
    PhaInv { nextCtx := s.nextCtx + 1
             pending := s.nextCtx :: s.pending
             accepted := s.accepted } := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro c hc
    first
    | (simp only [List.mem_cons] at hc
       rcases hc with hc | hc
       · subst hc; omega
       · have := h1 c hc; omega)
    | (simp at hc
       rcases hc with hc | hc
       · subst hc; omega
       · have := h1 c hc; omega)
    | grind
  · intro c hc
    first
    | (have := h2 c hc; show c < s.nextCtx + 1; omega)
    | grind
  · intro c hc hca
    first
    | (simp only [List.mem_cons] at hc
       rcases hc with hc | hc
       · subst hc; exact Nat.lt_irrefl _ (h2 _ hca)
       · exact h3 c hc hca)
    | (simp at hc
       rcases hc with hc | hc
       · subst hc; exact Nat.lt_irrefl _ (h2 _ hca)
       · exact h3 c hc hca)
    | grind
  · first
    | (show (s.nextCtx :: s.pending).Nodup
       rw [List.nodup_cons]
       exact ⟨fun hm => Nat.lt_irrefl _ (h1 _ hm), h4⟩)
    | (simp only [List.nodup_cons]
       exact ⟨fun hm => Nat.lt_irrefl _ (h1 _ hm), h4⟩)
    | grind
  · exact h5

theorem phaInv_recv (s : PhaState) (ctx : Nat) (hmem : ctx ∈ s.pending) (h : PhaInv s) :
    PhaInv { nextCtx := s.nextCtx
             pending := s.pending.erase ctx
             accepted := ctx :: s.accepted } := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro c hc
    first
    | exact h1 c (List.mem_of_mem_erase hc)
    | grind
  · intro c hc
    first
    | (simp only [List.mem_cons] at hc
       rcases hc with hc | hc
       · subst hc; exact h1 _ hmem
       · exact h2 c hc)
    | (simp at hc
       rcases hc with hc | hc
       · subst hc; exact h1 _ hmem
       · exact h2 c hc)
    | grind
  · intro c hc hca
    have hc' : c ≠ ctx ∧ c ∈ s.pending := by
      first
      | exact (List.Nodup.mem_erase_iff h4).mp hc
      | grind
    first
    | (simp only [List.mem_cons] at hca
       rcases hca with hca | hca
       · exact hc'.1 hca
       · exact h3 c hc'.2 hca)
    | (simp at hca
       rcases hca with hca | hca
       · exact hc'.1 hca
       · exact h3 c hc'.2 hca)
    | grind
  · first
    | exact List.Nodup.erase ctx h4
    | exact h4.erase ctx
    | exact List.Nodup.sublist (List.erase_sublist) h4
    | grind
  · first
    | (show (ctx :: s.accepted).Nodup
       rw [List.nodup_cons]
       exact ⟨h3 ctx hmem, h5⟩)
    | (simp only [List.nodup_cons]
       exact ⟨h3 ctx hmem, h5⟩)
    | grind

theorem phaInv_step : ∀ (s s' : PhaState), PhaInv s → Step s s' → PhaInv s'
  | s, _, h, .sendCertReq _ => phaInv_send s h
  | s, _, h, .recvCert _ ctx hmem => phaInv_recv s ctx hmem h

theorem phaInv_reachable (s : PhaState) (h : Reachable s) : PhaInv s := by
  induction h with
  | base => exact phaInv_base
  | step _ hs ih => exact phaInv_step _ _ ih hs

end Autoprize

theorem solution : Statement := by
  intro s h
  exact Autoprize.phaInv_reachable s h
