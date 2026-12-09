-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #790)

import Spec
open Autoprize

theorem lost_mono (a1 a2 pn : Nat) (h : a1 ≤ a2) (h1 : isPacketLost a1 pn = true) :
    isPacketLost a2 pn = true := by
  unfold isPacketLost at h1 ⊢
  have h3 : pn + kPacketThreshold ≤ a1 := of_decide_eq_true h1
  apply decide_eq_true
  omega

theorem mem_mono (l : List Nat) (a1 a2 pn : Nat) (h : a1 ≤ a2)
    (hm : pn ∈ declaredLost a1 l) : pn ∈ declaredLost a2 l := by
  simp only [declaredLost, List.mem_filter] at hm ⊢
  exact ⟨hm.1, lost_mono a1 a2 pn h hm.2⟩

theorem len_mono (l : List Nat) (a1 a2 : Nat) (h : a1 ≤ a2) :
    (List.filter (isPacketLost a1) l).length ≤ (List.filter (isPacketLost a2) l).length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have key := lost_mono a1 a2 x h
    by_cases h1 : isPacketLost a1 x = true
    · have h2 := key h1
      first
        | (simp [h1, h2]; omega)
        | simp [h1, h2, ih]
        | grind [List.filter_cons]
    · by_cases h2 : isPacketLost a2 x = true
      · first
          | (simp [h1, h2]; omega)
          | simp [h1, h2, ih]
          | grind [List.filter_cons]
      · first
          | (simp [h1, h2]; omega)
          | simp [h1, h2, ih]
          | grind [List.filter_cons]

theorem len_le (l : List Nat) (a : Nat) : (declaredLost a l).length ≤ l.length := by
  simp only [declaredLost]
  exact List.length_filter_le _ _

theorem solution : Statement := by
  intro inFlight a1 a2 h
  refine ⟨fun pn hm => mem_mono inFlight a1 a2 pn h hm, ?_, len_le inFlight a2⟩
  simp only [declaredLost]
  exact len_mono inFlight a1 a2 h
