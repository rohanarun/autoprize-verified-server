-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #434)

import Spec
open Autoprize

theorem contains_map_mem (hashes : List (Nat → Nat)) (k : Nat) (f : Nat → Nat)
    (hf : f ∈ hashes) : (hashes.map (fun h => h k)).contains (f k) = true := by
  have hm : f k ∈ hashes.map (fun h => h k) := List.mem_map.mpr ⟨f, hf, rfl⟩
  first
  | exact List.elem_iff.mpr hm
  | simpa using hm
  | (simp; exact ⟨f, hf, rfl⟩)
  | grind

theorem insertKey_mono (hashes : List (Nat → Nat)) (k : Nat) (bs : BitSet) (i : Nat)
    (h : bs i = true) : insertKey hashes k bs i = true := by
  simp only [insertKey, setPositions]
  split
  · rfl
  · exact h

theorem insertKey_sets (hashes : List (Nat → Nat)) (k : Nat) (bs : BitSet) (f : Nat → Nat)
    (hf : f ∈ hashes) : insertKey hashes k bs (f k) = true := by
  simp only [insertKey, setPositions]
  split
  · rfl
  · rename_i hc
    exact absurd (contains_map_mem hashes k f hf) hc

theorem foldl_mono (hashes : List (Nat → Nat)) (keys : List Nat) :
    ∀ (bs : BitSet) (i : Nat), bs i = true →
      keys.foldl (fun bs k => insertKey hashes k bs) bs i = true := by
  induction keys with
  | nil => intro bs i h; exact h
  | cons x xs ih =>
    intro bs i h
    rw [List.foldl_cons]
    exact ih (insertKey hashes x bs) i (insertKey_mono hashes x bs i h)

theorem foldl_member (hashes : List (Nat → Nat)) (k : Nat) (keys : List Nat) :
    ∀ (init : BitSet), k ∈ keys → ∀ f ∈ hashes,
      keys.foldl (fun bs k => insertKey hashes k bs) init (f k) = true := by
  induction keys with
  | nil => intro init hk; cases hk
  | cons x xs ih =>
    intro init hk f hf
    rw [List.foldl_cons]
    rcases List.mem_cons.mp hk with h | h
    · rw [h]
      exact foldl_mono hashes xs (insertKey hashes x init) (f x) (insertKey_sets hashes x init f hf)
    · exact ih (insertKey hashes x init) h f hf

theorem solution : Statement := by
  intro hashes keys init k hk
  unfold mayContain buildBloom
  have h : ∀ b ∈ hashes.map (fun h => h k),
      (keys.foldl (fun bs k => insertKey hashes k bs) init : Nat → Bool) b = true := by
    intro b hb
    obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hb
    exact foldl_member hashes k keys init hk f hf
  exact List.all_eq_true.mpr h
