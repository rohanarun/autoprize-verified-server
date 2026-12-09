-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #517)

import Spec
open Autoprize

def lsmOrOpt : Option RecordVal → Option RecordVal → Option RecordVal
  | some r, _ => some r
  | none, b => b

theorem lsm_lookup_cons (k : Nat) (e : KVEntry) (rest : List KVEntry) :
    lookupLevel k (e :: rest) = if e.key == k then some e.rval else lookupLevel k rest := by
  first
  | rfl
  | (simp only [lookupLevel]; done)
  | (simp [lookupLevel]; done)

theorem lsm_lookup_nil (k : Nat) : lookupLevel k [] = none := by
  first
  | rfl
  | (simp [lookupLevel]; done)

theorem lsm_compact_nil_left (ys : List KVEntry) :
    compactKeepTombstones [] ys = ys := by
  first
  | rfl
  | (rw [compactKeepTombstones]; done)
  | (simp [compactKeepTombstones]; done)
  | (unfold compactKeepTombstones; simp; done)

theorem lsm_compact_nil_right (x : KVEntry) (xs : List KVEntry) :
    compactKeepTombstones (x :: xs) [] = x :: xs := by
  first
  | rfl
  | (simp [compactKeepTombstones]; done)
  | (rw [compactKeepTombstones]; done)
  | (unfold compactKeepTombstones; simp; done)

theorem lsm_compact_cons_cons (x y : KVEntry) (xs ys : List KVEntry) :
    compactKeepTombstones (x :: xs) (y :: ys) =
      (if x.key < y.key then
        x :: compactKeepTombstones xs (y :: ys)
      else if y.key < x.key then
        y :: compactKeepTombstones (x :: xs) ys
      else
        x :: compactKeepTombstones xs ys) := by
  first
  | rfl
  | (rw [compactKeepTombstones]; done)
  | (simp only [compactKeepTombstones]; done)
  | (simp [compactKeepTombstones]; done)
  | (unfold compactKeepTombstones; simp; done)

theorem lsm_sorted_tail (x : KVEntry) (xs : List KVEntry) :
    StrictlySorted (x :: xs) → StrictlySorted xs := by
  intro h
  cases xs with
  | nil => trivial
  | cons b rest =>
    have h' : x.key < b.key ∧ StrictlySorted (b :: rest) := h
    exact h'.2

theorem lsm_lookup_none_of_lt (k : Nat) :
    ∀ (xs : List KVEntry) (x : KVEntry),
      StrictlySorted (x :: xs) → k < x.key → lookupLevel k (x :: xs) = none := by
  intro xs
  induction xs with
  | nil =>
    intro x _ hk
    have hne : ¬ (x.key == k) = true := by
      rw [beq_iff_eq]; omega
    rw [lsm_lookup_cons k x [], if_neg hne, lsm_lookup_nil]
  | cons b rest ih =>
    intro x h hk
    have h' : x.key < b.key ∧ StrictlySorted (b :: rest) := h
    have hne : ¬ (x.key == k) = true := by
      rw [beq_iff_eq]; omega
    have hb : k < b.key := by
      have := h'.1
      omega
    rw [lsm_lookup_cons k x (b :: rest), if_neg hne]
    exact ih b h'.2 hb

theorem lsm_lookup_compact (k : Nat) :
    ∀ (xs ys : List KVEntry), StrictlySorted xs → StrictlySorted ys →
      lookupLevel k (compactKeepTombstones xs ys) =
        lsmOrOpt (lookupLevel k xs) (lookupLevel k ys) := by
  intro xs
  induction xs with
  | nil =>
    intro ys _ _
    rw [lsm_compact_nil_left, lsm_lookup_nil]
    all_goals rfl
  | cons x xs ihx =>
    intro ys
    induction ys with
    | nil =>
      intro _ _
      rw [lsm_compact_nil_right, lsm_lookup_nil]
      all_goals (cases lookupLevel k (x :: xs) <;> rfl)
    | cons y ys ihy =>
      intro hx hy
      have hxs := lsm_sorted_tail x xs hx
      have hys := lsm_sorted_tail y ys hy
      rw [lsm_compact_cons_cons]
      by_cases h1 : x.key < y.key
      · rw [if_pos h1, lsm_lookup_cons k x (compactKeepTombstones xs (y :: ys)),
          ihx (y :: ys) hxs hy, lsm_lookup_cons k x xs]
        by_cases hk : (x.key == k) = true
        · rw [if_pos hk, if_pos hk]
          all_goals rfl
        · rw [if_neg hk, if_neg hk]
          all_goals rfl
      · rw [if_neg h1]
        by_cases h2 : y.key < x.key
        · rw [if_pos h2, lsm_lookup_cons k y (compactKeepTombstones (x :: xs) ys),
            ihy hx hys]
          by_cases hk : (y.key == k) = true
          · have hkeq : y.key = k := beq_iff_eq.mp hk
            have hlt : k < x.key := by omega
            rw [if_pos hk, lsm_lookup_none_of_lt k xs x hx hlt,
              lsm_lookup_cons k y ys, if_pos hk]
            all_goals rfl
          · rw [if_neg hk, lsm_lookup_cons k y ys, if_neg hk]
            all_goals rfl
        · rw [if_neg h2, lsm_lookup_cons k x (compactKeepTombstones xs ys),
            ihx ys hxs hys]
          have heq : x.key = y.key := by omega
          by_cases hk : (x.key == k) = true
          · rw [if_pos hk, lsm_lookup_cons k x xs, if_pos hk]
            all_goals rfl
          · have hk' : ¬ (y.key == k) = true := by
              rw [← heq]; exact hk
            rw [if_neg hk, lsm_lookup_cons k x xs, if_neg hk,
              lsm_lookup_cons k y ys, if_neg hk']
            all_goals rfl

theorem solution : Statement := by
  unfold Statement
  intro l0 l1 l2 k h0 h1
  unfold readTwo readThree
  rw [lsm_lookup_compact k l0 l1 h0 h1]
  cases lookupLevel k l0 <;> cases lookupLevel k l1 <;> rfl
