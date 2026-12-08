-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #88)

import Spec

open Autoprize

private theorem exactReduction (a : Int) :
    montReduce a * 65536 = a - toInt16 (a*qinv)*q := by
  dsimp only [montReduce]
  have exactDiv : ∃ z, a - toInt16 (a*qinv)*q = 65536*z := by
    dsimp only [toInt16,qinv,q]
    split
    · exact ⟨169*a + 3329*((a*(-3327))/65536) + 3329, by omega⟩
    · exact ⟨169*a + 3329*((a*(-3327))/65536), by omega⟩
  obtain ⟨z,eq⟩ := exactDiv
  rw [eq]; omega

private theorem reduce (a : Int) (lo : -q*32768 ≤ a) (hi : a < q*32768) :
    montReduce a * 65536 % q = a % q ∧ -q < montReduce a ∧ montReduce a < q := by
  have eq := exactReduction a
  let t := toInt16 (a*qinv)
  have bounds : -32768 ≤ t ∧ t ≤ 32767 := by dsimp [t,toInt16]; split <;> omega
  change montReduce a * 65536 = a-t*q at eq
  unfold q at *
  constructor
  · rw [eq,Int.sub_mul_emod_self_right]
  · omega

theorem solution : Autoprize.Statement := by
  refine ⟨reduce,?_⟩
  intro a b al au bl bu
  unfold q at al au bl bu
  have bound : (a*b).natAbs ≤ 3328*3328 := by
    rw [Int.natAbs_mul]
    exact Nat.mul_le_mul (by omega) (by omega)
  have first := reduce (a*b) (by unfold q; omega) (by unfold q; omega)
  have second := reduce (montReduce (a*b)*r2) (by unfold q r2 at *; omega) (by unfold q r2 at *; omega)
  refine ⟨?_,second.2⟩
  let u := montReduce (a*b)
  let v := montMul a b
  let t := toInt16 (a*b*qinv)
  let w := toInt16 (u*r2*qinv)
  have h₁ : u*65536 = a*b - t*3329 := exactReduction (a*b)
  have h₂ : v*65536 = u*1353 - w*3329 := exactReduction (u*r2)
  have eq : v = a*b + (49*u - 3327*v - 169*w - t)*3329 := by omega
  change v % 3329 = (a*b) % 3329
  rw [eq, Int.add_mul_emod_self_right]
