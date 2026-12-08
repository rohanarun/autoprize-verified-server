-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #123)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem setHash_mono (m : Nat) (h : Nat → Nat) (key : Nat) (b : Bits) (i : Nat)
    (hb : b i = true) : setHash m h key b i = true := by
  simp only [setHash]
  by_cases hi : i = h key % m <;> simp [hi, hb]

theorem setHash_self (m : Nat) (h : Nat → Nat) (key : Nat) (b : Bits) :
    setHash m h key b (h key % m) = true := by
  simp [setHash]

theorem insertOne_cons (m : Nat) (g : Nat → Nat) (t : List (Nat → Nat)) (key : Nat) (b : Bits) :
    insertOne m (g :: t) key b = insertOne m t key (setHash m g key b) := rfl

theorem insertOne_mono (m : Nat) (hs : List (Nat → Nat)) (key : Nat) :
    ∀ (b : Bits) (i : Nat), b i = true → insertOne m hs key b i = true := by
  induction hs with
  | nil =>
    intro b i hb
    exact hb
  | cons g t ih =>
    intro b i hb
    rw [insertOne_cons]
    exact ih _ i (setHash_mono m g key b i hb)

theorem insertOne_sets (m : Nat) (hs : List (Nat → Nat)) (key : Nat) (h : Nat → Nat) :
    ∀ (b : Bits), h ∈ hs → insertOne m hs key b (h key % m) = true := by
  induction hs with
  | nil =>
    intro b hh
    cases hh
  | cons g t ih =>
    intro b hh
    rw [insertOne_cons]
    rcases List.mem_cons.mp hh with h1 | h1
    · subst h1
      exact insertOne_mono m t key _ _ (setHash_self m _ key b)
    · exact ih _ h1

theorem foldl_mono (m : Nat) (hs : List (Nat → Nat)) (keys : List Nat) :
    ∀ (b : Bits) (i : Nat), b i = true →
      keys.foldl (fun acc k => insertOne m hs k acc) b i = true := by
  induction keys with
  | nil =>
    intro b i hb
    exact hb
  | cons a t ih =>
    intro b i hb
    rw [List.foldl_cons]
    exact ih _ i (insertOne_mono m hs a b i hb)

theorem foldl_sets (m : Nat) (hs : List (Nat → Nat)) (keys : List Nat) (k : Nat) (h : Nat → Nat) :
    ∀ (b : Bits), k ∈ keys → h ∈ hs →
      keys.foldl (fun acc k => insertOne m hs k acc) b (h k % m) = true := by
  induction keys with
  | nil =>
    intro b hk _
    cases hk
  | cons a t ih =>
    intro b hk hh
    rw [List.foldl_cons]
    rcases List.mem_cons.mp hk with h1 | h1
    · subst h1
      exact foldl_mono m hs t _ _ (insertOne_sets m hs _ h b hh)
    · exact ih _ h1 hh

end AutoprizeSolution

open AutoprizeSolution in
theorem solution : Statement := by
  intro m hashes keys k _ hk
  unfold mayContain insertAll
  rw [List.all_eq_true]
  intro h hh
  exact foldl_sets m hashes keys k h (fun _ => false) hk hh
