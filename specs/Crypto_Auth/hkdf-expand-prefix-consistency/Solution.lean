-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #586)

import Spec
open Autoprize

theorem genBlocks_length (blockFn : Nat → List UInt8) (hlen : Nat)
    (hb : ∀ i, (blockFn i).length = hlen) :
    ∀ n, (genBlocks blockFn n).length = n * hlen := by
  intro n
  induction n with
  | zero => simp [genBlocks]
  | succ n ih =>
    simp only [genBlocks, List.length_append, ih, hb, Nat.add_mul, Nat.one_mul]

theorem genBlocks_prefix (blockFn : Nat → List UInt8) (m : Nat) :
    ∀ k, ∃ t, genBlocks blockFn (m + k) = genBlocks blockFn m ++ t := by
  intro k
  induction k with
  | zero => exact ⟨[], by simp⟩
  | succ k ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨t ++ blockFn (m + k + 1), ?_⟩
    show genBlocks blockFn (m + k) ++ blockFn (m + k + 1) = _
    rw [ht, List.append_assoc]

theorem ceil_mul_ge (hlen L : Nat) (h : 0 < hlen) :
    L ≤ ((L + hlen - 1) / hlen) * hlen := by
  have h1 := Nat.div_add_mod (L + hlen - 1) hlen
  have h2 := Nat.mod_lt (L + hlen - 1) h
  rw [Nat.mul_comm] at h1
  omega

theorem ceil_mono (hlen L1 L2 : Nat) (h : L1 ≤ L2) :
    (L1 + hlen - 1) / hlen ≤ (L2 + hlen - 1) / hlen := by
  apply Nat.div_le_div_right
  omega

theorem solution : Statement := by
  intro blockFn hlen L1 L2 hpos hb hle
  unfold hkdfExpand
  have hm := ceil_mono hlen L1 L2 hle
  obtain ⟨t, ht⟩ := genBlocks_prefix blockFn ((L1 + hlen - 1) / hlen)
    ((L2 + hlen - 1) / hlen - (L1 + hlen - 1) / hlen)
  rw [Nat.add_sub_of_le hm] at ht
  rw [ht, List.take_take, Nat.min_eq_left hle]
  have hlen1 := genBlocks_length blockFn hlen hb ((L1 + hlen - 1) / hlen)
  have hge := ceil_mul_ge hlen L1 hpos
  exact List.take_append_of_le_length (by omega)
