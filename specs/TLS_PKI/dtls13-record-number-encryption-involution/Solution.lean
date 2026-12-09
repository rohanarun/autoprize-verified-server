-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #496)

import Spec

theorem solution : Autoprize.Statement := by
  intro mask sn hlen
  induction mask generalizing sn with
  | nil =>
    cases sn with
    | nil => rfl
    | cons _ _ => simp at hlen
  | cons a as ih =>
    cases sn with
    | nil => simp at hlen
    | cons b bs =>
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      simp only [Autoprize.xorBytes, List.cons.injEq]
      refine ⟨?_, ih bs hlen⟩
      apply UInt8.toBitVec_inj.mp
      simp only [UInt8.toBitVec_xor]
      rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
