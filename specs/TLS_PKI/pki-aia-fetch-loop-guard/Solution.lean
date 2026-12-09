-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1169)

import Spec
open Autoprize

theorem len (iss : Nat → Option Nat) (isRoot : Nat → Bool) : ∀ fuel visited cur,
    (aiaFetch iss isRoot fuel visited cur).length ≤ fuel + 1 := by
  intro fuel
  induction fuel with
  | zero => intros; simp [aiaFetch]
  | succ f ih =>
    intro visited cur
    simp only [aiaFetch]
    by_cases hr : isRoot cur = true
    · rw [if_pos hr]; simp
    · rw [if_neg hr]
      cases hi : iss cur with
      | none => simp
      | some next =>
        simp only []
        by_cases hn : next ∈ cur :: visited
        · rw [if_pos hn]; simp
        · rw [if_neg hn]
          simp only [List.length_cons]
          have := ih (cur :: visited) next
          omega

theorem gen (iss : Nat → Option Nat) (isRoot : Nat → Bool) : ∀ fuel visited cur, cur ∉ visited →
    (∀ x ∈ aiaFetch iss isRoot fuel visited cur, x ∉ visited) ∧
    noDupList (aiaFetch iss isRoot fuel visited cur) := by
  intro fuel
  induction fuel with
  | zero => intro visited cur hc; simp [aiaFetch, noDupList, hc]
  | succ f ih =>
    intro visited cur hc
    simp only [aiaFetch]
    by_cases hr : isRoot cur = true
    · rw [if_pos hr]; simp [noDupList, hc]
    · rw [if_neg hr]
      cases hi : iss cur with
      | none => simp [noDupList, hc]
      | some next =>
        simp only []
        by_cases hn : next ∈ cur :: visited
        · rw [if_pos hn]; simp [noDupList, hc]
        · rw [if_neg hn]
          have ⟨h1, h2⟩ := ih (cur :: visited) next hn
          refine ⟨?_, ?_⟩
          · intro x hx
            rcases List.mem_cons.mp hx with rfl | hx
            · exact hc
            · exact fun hv => h1 x hx (List.mem_cons_of_mem _ hv)
          · exact ⟨fun hm => h1 cur hm List.mem_cons_self, h2⟩

theorem solution : Autoprize.Statement := by
  refine ⟨fun iss isRoot fuel cur visited => len iss isRoot fuel visited cur, ?_⟩
  intro iss isRoot fuel cur visited _ hc
  exact (gen iss isRoot fuel visited cur hc).2
