-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #752)

import Spec
open Autoprize

theorem noStore_not_fresh (sh : Bool) (cc : CacheCtrl) (age : Nat)
    (h : cc.noStore = true) : isFresh sh cc age = false := by
  first
  | simp [isFresh, h]
  | (unfold isFresh; rw [h]; rfl)

theorem private_indep (cc : CacheCtrl) (s1 s2 : Option Nat) (age : Nat) :
    isFresh false { cc with sMaxAge := s1 } age
      = isFresh false { cc with sMaxAge := s2 } age := by
  first
  | rfl
  | simp [isFresh, freshnessLifetime]
  | (cases cc; simp [isFresh, freshnessLifetime])

theorem fresh_lt_of_fresh (sh : Bool) (cc : CacheCtrl) (age : Nat)
    (h : isFresh sh cc age = true) :
    cc.noStore = false ∧ age < freshnessLifetime sh cc := by
  unfold isFresh at h
  cases hn : cc.noStore
  · rw [hn] at h
    refine ⟨rfl, ?_⟩
    first
    | simpa using h
    | exact of_decide_eq_true (by simpa using h)
  · rw [hn] at h
    simp at h

theorem fresh_of_lt (sh : Bool) (cc : CacheCtrl) (age : Nat)
    (hn : cc.noStore = false) (hl : age < freshnessLifetime sh cc) :
    isFresh sh cc age = true := by
  unfold isFresh
  rw [hn]
  first
  | simpa using hl
  | simp [hl]

theorem fresh_mono (sh : Bool) (cc : CacheCtrl) (a1 a2 : Nat)
    (h1 : a1 ≤ a2) (h2 : isFresh sh cc a2 = true) :
    isFresh sh cc a1 = true := by
  have h := fresh_lt_of_fresh sh cc a2 h2
  exact fresh_of_lt sh cc a1 h.1 (by omega)

theorem solution : Statement :=
  ⟨noStore_not_fresh, private_indep, fresh_mono⟩
