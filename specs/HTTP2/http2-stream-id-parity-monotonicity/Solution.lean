-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #261)

import Spec
open Autoprize

namespace Autoprize

abbrev Inv (s : AllocState) : Prop :=
  (∀ c ∈ s.clientIds, c % 2 = 1 ∧ c ≤ s.lastClient) ∧
  (∀ v ∈ s.serverIds, v % 2 = 0 ∧ v > 0 ∧ v ≤ s.lastServer) ∧
  s.clientIds.Nodup ∧
  s.serverIds.Nodup ∧
  (∀ x, x ∈ s.clientIds -> x ∉ s.serverIds)

theorem inv_base :
    Inv { lastClient := 0, lastServer := 0, clientIds := [], serverIds := [] } := by
  dsimp only [Inv]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro c hc
    exact absurd hc List.not_mem_nil
  · intro v hv
    exact absurd hv List.not_mem_nil
  · first | exact List.nodup_nil | exact List.Pairwise.nil | simp
  · first | exact List.nodup_nil | exact List.Pairwise.nil | simp
  · intro x hx
    exact absurd hx List.not_mem_nil

theorem inv_step_client (s : AllocState) (sid : Nat)
    (hodd : sid % 2 = 1) (hgt : sid > s.lastClient) (hi : Inv s) :
    Inv { s with lastClient := sid, clientIds := sid :: s.clientIds } := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hi
  dsimp only [Inv]
  refine ⟨?_, h2, ?_, h4, ?_⟩
  · intro c hc
    rcases List.mem_cons.mp hc with hcs | hc
    · exact ⟨by rw [hcs]; exact hodd, by omega⟩
    · have hh := h1 c hc
      exact ⟨hh.1, by omega⟩
  · refine List.nodup_cons.mpr ⟨?_, h3⟩
    intro hm
    have hh := h1 sid hm
    omega
  · intro x hx hy
    rcases List.mem_cons.mp hx with hxs | hx
    · have hh := h2 x hy
      omega
    · exact h5 x hx hy

theorem inv_step_server (s : AllocState) (sid : Nat)
    (hev : sid % 2 = 0) (hpos : sid > 0) (hgt : sid > s.lastServer) (hi : Inv s) :
    Inv { s with lastServer := sid, serverIds := sid :: s.serverIds } := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hi
  dsimp only [Inv]
  refine ⟨h1, ?_, h3, ?_, ?_⟩
  · intro v hv
    rcases List.mem_cons.mp hv with hvs | hv
    · exact ⟨by rw [hvs]; exact hev, by omega, by omega⟩
    · have hh := h2 v hv
      exact ⟨hh.1, hh.2.1, by omega⟩
  · refine List.nodup_cons.mpr ⟨?_, h4⟩
    intro hm
    have hh := h2 sid hm
    omega
  · intro x hx hy
    rcases List.mem_cons.mp hy with hys | hy
    · have hh := h1 x hx
      omega
    · exact h5 x hx hy

theorem inv_step {s s' : AllocState} (hi : Inv s) (hs : Step s s') : Inv s' := by
  cases hs with
  | openClient sid hodd hgt => exact inv_step_client s sid hodd hgt hi
  | openServer sid hev hpos hgt => exact inv_step_server s sid hev hpos hgt hi

theorem inv_reachable (s : AllocState) (h : Reachable s) : Inv s := by
  induction h with
  | base => exact inv_base
  | step _ hs ih => exact inv_step ih hs

end Autoprize

theorem solution : Statement := by
  intro s h
  exact inv_reachable s h
