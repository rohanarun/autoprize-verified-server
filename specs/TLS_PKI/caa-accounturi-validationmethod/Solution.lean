-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #858)

import Spec
open Autoprize

theorem accounturi_shrinks (ca acct method u : Nat) (r : CAA8657) :
    caa8657Allows { r with accountUri := some u } ca acct method = true →
    caa8657Allows { r with accountUri := none } ca acct method = true ∧ acct = u := by
  intro h
  obtain ⟨c, a, m⟩ := r
  first
  | (cases m <;> simp_all [caa8657Allows] <;> done)
  | (cases m <;> simp [caa8657Allows] at h ⊢ <;> grind)
  | grind [caa8657Allows]

theorem methods_shrinks (ca acct method : Nat) (ms : List Nat) (r : CAA8657) :
    caa8657Allows { r with allowedMethods := some ms } ca acct method = true →
    caa8657Allows { r with allowedMethods := none } ca acct method = true ∧ ms.contains method = true := by
  intro h
  obtain ⟨c, a, m⟩ := r
  first
  | (cases a <;> simp_all [caa8657Allows] <;> done)
  | (cases a <;> simp [caa8657Allows] at h ⊢ <;> grind)
  | grind [caa8657Allows]

theorem solution : Statement :=
  ⟨accounturi_shrinks, methods_shrinks⟩
