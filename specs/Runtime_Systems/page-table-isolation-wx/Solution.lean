-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #130)

import Spec
open Autoprize

def WXIsoInv (kpfns : Nat -> Bool) (s : State) : Prop :=
  s.kernelPfns = kpfns ∧
  ∀ vpn e, s.pt vpn = some e ->
    ¬ (e.writable = true ∧ e.exec = true) ∧
    (e.user = true -> kpfns e.pfn = false)

theorem wxIsoInv_init (kpfns : Nat -> Bool) : WXIsoInv kpfns (initState kpfns) := by
  refine ⟨rfl, ?_⟩
  intro vpn e h
  have h' : (none : Option PTE) = some e := h
  cases h'

theorem wxIsoInv_step (kpfns : Nat -> Bool) (s s' : State)
    (hi : WXIsoInv kpfns s) (hs : Step s s') : WXIsoInv kpfns s' := by
  obtain ⟨hk, hpt⟩ := hi
  cases hs with
  | mapPage vpn0 e0 hWX hNoKern =>
    refine ⟨hk, ?_⟩
    intro v e hv
    change (if v = vpn0 then some e0 else s.pt v) = some e at hv
    by_cases hvv : v = vpn0
    · rw [if_pos hvv] at hv
      cases hv
      refine ⟨hWX, ?_⟩
      intro hu
      rw [← hk]
      exact hNoKern hu
    · rw [if_neg hvv] at hv
      exact hpt v e hv
  | protectPage vpn0 e0 w x hCur hWX =>
    refine ⟨hk, ?_⟩
    intro v e hv
    change (if v = vpn0 then some { e0 with writable := w, exec := x } else s.pt v) = some e at hv
    by_cases hvv : v = vpn0
    · rw [if_pos hvv] at hv
      cases hv
      refine ⟨hWX, ?_⟩
      intro hu
      exact (hpt vpn0 e0 hCur).2 hu
    · rw [if_neg hvv] at hv
      exact hpt v e hv
  | unmapPage vpn0 =>
    refine ⟨hk, ?_⟩
    intro v e hv
    change (if v = vpn0 then none else s.pt v) = some e at hv
    by_cases hvv : v = vpn0
    · rw [if_pos hvv] at hv
      cases hv
    · rw [if_neg hvv] at hv
      exact hpt v e hv

theorem wxIsoInv_reachable (kpfns : Nat -> Bool) (s : State)
    (h : Reachable kpfns s) : WXIsoInv kpfns s := by
  induction h with
  | init => exact wxIsoInv_init kpfns
  | step _ hs ih => exact wxIsoInv_step kpfns _ _ ih hs

theorem solution : Statement := by
  intro kpfns s h vpn e he
  exact (wxIsoInv_reachable kpfns s h).2 vpn e he
