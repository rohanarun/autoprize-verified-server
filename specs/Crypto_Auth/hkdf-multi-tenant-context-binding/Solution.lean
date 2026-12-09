-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #607)

import Spec
open Autoprize

theorem prefix_inj (a b r s : List Nat)
    (h : (a.length :: a) ++ r = (b.length :: b) ++ s) : a = b ∧ r = s := by
  simp only [List.cons_append, List.cons.injEq] at h
  obtain ⟨hl, h2⟩ := h
  exact List.append_inj h2 hl

theorem encode_split (c : TenantCtx) :
    encodeTenantInfo c =
      c.keyVersion :: ((c.tenantId.length :: c.tenantId) ++ (c.purpose.length :: c.purpose)) := by
  simp [encodeTenantInfo, List.cons_append]

theorem solution : Statement := by
  intro c1 c2 h
  cases c1 with
  | mk t1 p1 k1 =>
  cases c2 with
  | mk t2 p2 k2 =>
  have h' : k1 :: ((t1.length :: t1) ++ (p1.length :: p1)) =
      k2 :: ((t2.length :: t2) ++ (p2.length :: p2)) :=
    (encode_split ⟨t1, p1, k1⟩).symm.trans (h.trans (encode_split ⟨t2, p2, k2⟩))
  injection h' with hk h2
  obtain ⟨ht, hp⟩ := prefix_inj _ _ _ _ h2
  injection hp with _ hp'
  subst hk ht hp'
  rfl
