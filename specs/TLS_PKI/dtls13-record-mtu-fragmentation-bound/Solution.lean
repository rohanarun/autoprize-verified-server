-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #728)

import Spec
open Autoprize

theorem mtuChunkAux_zero_nil (cap : Nat) : mtuChunkAux 0 cap [] = [] := by
  first
  | rfl
  | simp [mtuChunkAux]

theorem mtuChunkAux_zero_cons (cap : Nat) (a : UInt8) (as : List UInt8) :
    mtuChunkAux 0 cap (a :: as) = [a :: as] := by
  first
  | rfl
  | simp [mtuChunkAux]

theorem mtuChunkAux_succ_nil (n cap : Nat) : mtuChunkAux (n + 1) cap [] = [] := by
  first
  | rfl
  | simp [mtuChunkAux]

theorem mtuChunkAux_succ_cons (n cap : Nat) (a : UInt8) (as : List UInt8) :
    mtuChunkAux (n + 1) cap (a :: as) =
      (if (a :: as).length ≤ cap then [a :: as]
       else (a :: as).take cap :: mtuChunkAux n cap ((a :: as).drop cap)) := by
  first
  | rfl
  | simp only [mtuChunkAux]
  | (rw [mtuChunkAux])

theorem mtuChunkAux_flatten (fuel cap : Nat) (xs : List UInt8) :
    (mtuChunkAux fuel cap xs).flatten = xs := by
  induction fuel generalizing xs with
  | zero =>
    cases xs with
    | nil => rw [mtuChunkAux_zero_nil]; rfl
    | cons a as => rw [mtuChunkAux_zero_cons]; simp
  | succ n ih =>
    cases xs with
    | nil => rw [mtuChunkAux_succ_nil]; rfl
    | cons a as =>
      rw [mtuChunkAux_succ_cons]
      by_cases h : (a :: as).length ≤ cap
      · rw [if_pos h]
        simp
      · rw [if_neg h, List.flatten_cons, ih]
        exact List.take_append_drop cap (a :: as)

theorem mtuChunkAux_bound (fuel cap : Nat) (xs : List UInt8) (hcap : 0 < cap)
    (hlen : xs.length ≤ fuel) :
    ∀ f ∈ mtuChunkAux fuel cap xs, f.length ≤ cap := by
  induction fuel generalizing xs with
  | zero =>
    cases xs with
    | nil =>
      intro f hf
      rw [mtuChunkAux_zero_nil] at hf
      exact absurd hf (List.not_mem_nil)
    | cons a as =>
      exfalso
      simp at hlen
  | succ n ih =>
    cases xs with
    | nil =>
      intro f hf
      rw [mtuChunkAux_succ_nil] at hf
      exact absurd hf (List.not_mem_nil)
    | cons a as =>
      intro f hf
      rw [mtuChunkAux_succ_cons] at hf
      by_cases h : (a :: as).length ≤ cap
      · rw [if_pos h] at hf
        rw [List.mem_singleton] at hf
        rw [hf]
        exact h
      · rw [if_neg h, List.mem_cons] at hf
        rcases hf with hf | hf
        · rw [hf, List.length_take]
          omega
        · apply ih ((a :: as).drop cap) _ f hf
          rw [List.length_drop]
          omega

theorem solution : Statement := by
  intro mtu overhead xs h
  unfold mtuFragment
  refine ⟨mtuChunkAux_flatten _ _ _, ?_⟩
  intro frag hf
  have hb := mtuChunkAux_bound xs.length (mtu - overhead) xs (by omega) (Nat.le_refl _) frag hf
  omega
