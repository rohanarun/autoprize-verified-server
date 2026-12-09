-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #743)

import Spec
open Autoprize

theorem extOk_iff (sup : List Nat) (e : X509Ext) :
    extOk sup e = true ↔ (e.critical = true → sup.contains e.oid = true) := by
  cases e with
  | mk oid c =>
    cases c <;> first | (simp [extOk]; done) | grind [extOk]

theorem part1 (sup : List Nat) (exts : List X509Ext) :
    extsAccepted sup exts = true ↔
      ∀ e, e ∈ exts → e.critical = true → sup.contains e.oid = true := by
  unfold extsAccepted
  rw [List.all_eq_true]
  constructor
  · intro h e he
    exact (extOk_iff sup e).mp (h e he)
  · intro h e he
    exact (extOk_iff sup e).mpr (h e he)

theorem part2 (sup : List Nat) (exts : List X509Ext) (oid : Nat) :
    extsAccepted sup ({ oid := oid, critical := false } :: exts) = extsAccepted sup exts := by
  first
    | (simp [extsAccepted, extOk]; done)
    | (unfold extsAccepted; rw [List.all_cons]; simp [extOk])

theorem solution : Statement :=
  ⟨part1, part2⟩
