-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #83)

import Spec

open Autoprize

private theorem readAfterWrites (ws : List (Nat × Nat)) (vs : Nat → List (Nat × Nat))
    (k ts c : Nat) (ht : ts < c) :
    readAt (applyWrites c ws vs k) ts = readAt (vs k) ts := by
  induction ws generalizing vs with
  | nil => rfl
  | cons p ws ih =>
    rw [applyWrites, List.foldl_cons]
    rw [← applyWrites, ih]
    by_cases he : k = p.1 <;> simp [he,readAt, Nat.not_le_of_lt ht]

private theorem stepReads {s t : State} (st : Step s t) (k ts : Nat) (h : ts < s.nextTs) :
    ts < t.nextTs ∧ readAt (t.versions k) ts = readAt (s.versions k) ts := by
  cases st <;> try exact ⟨h, rfl⟩
  case commitTx => exact ⟨Nat.lt_succ_of_lt h, readAfterWrites _ _ _ _ _ h⟩

-- Each historical version persists, and every new write installs its timestamp and value.
private theorem versionsAfterWrites (ws : List (Nat × Nat)) (c : Nat) (vs : Nat → List (Nat × Nat))
    (k : Nat) (p : Nat × Nat) :
    p ∈ vs k ∨ (p.1 = c ∧ (k,p.2) ∈ ws) → p ∈ applyWrites c ws vs k := by
  induction ws generalizing vs with
  | nil => simp [applyWrites]
  | cons w ws ih =>
    rw [applyWrites, List.foldl_cons, ← applyWrites]
    intro h
    apply ih
    rcases h with old | ⟨hc, hw⟩
    · left
      split <;> simp_all
    · rcases List.mem_cons.mp hw with he | hw
      · left
        cases w; cases p
        simp_all
      · exact Or.inr ⟨hc,hw⟩

private def Present (s : State) := ∀ tx ∈ s.committed, ∀ k v,
  (k,v) ∈ tx.writeSet → (tx.commitTs,v) ∈ s.versions k

private def Compatible (s : State) := ∀ a ∈ s.committed, ∀ b ∈ s.committed,
  a.txId ≠ b.txId → a.startTs < b.commitTs → b.startTs < a.commitTs →
  ∀ k, ¬ (writesKey a.writeSet k ∧ writesKey b.writeSet k)

private theorem nonconflict {s : State} {tx : ActiveTx} (present : Present s)
    (ok : ∀ kv ∈ tx.writeSet, hasWriteAfter (s.versions kv.1) tx.startTs = false)
    {b : CommittedTx} (hb : b ∈ s.committed) (lt : tx.startTs < b.commitTs)
    {k : Nat} (aWrites : writesKey tx.writeSet k) (bWrites : writesKey b.writeSet k) : False := by
  obtain ⟨v,hv⟩ := aWrites
  obtain ⟨w,hw⟩ := bWrites
  have earlier := ok (k,v) hv
  simp [hasWriteAfter, List.any_eq_false] at earlier
  exact (Nat.not_lt_of_ge (earlier _ _ (present b hb k w hw))) lt

private theorem invariant {s : State} (r : Reachable s) : Present s ∧ Compatible s := by
  induction r with
  | init => simp [Present, Compatible, initState]
  | step _ st ih =>
    obtain ⟨present, compat⟩ := ih
    cases st <;> try exact ⟨present, compat⟩
    case commitTx tx pre post split ok =>
      constructor
      · intro t ht k v hv
        apply versionsAfterWrites
        rcases List.mem_cons.mp ht with rfl | old
        · exact Or.inr ⟨rfl,hv⟩
        · exact Or.inl (present _ old k v hv)
      · intro a ha b hb ne ab ba k h
        rcases List.mem_cons.mp ha with rfl | ha <;> rcases List.mem_cons.mp hb with rfl | hb
        · exact ne rfl
        · exact nonconflict present ok hb ab h.1 h.2
        · exact nonconflict present ok ha ba h.2 h.1
        · exact compat _ ha _ hb ne ab ba k h

theorem solution : Autoprize.Statement := by
  constructor
  · intro s t reach multi k ts ht
    clear reach
    induction multi with
    | refl => rfl
    | step st _ ih =>
      obtain ⟨hlt,eq⟩ := stepReads st k ts ht
      exact (ih hlt).trans eq
  · intro s reach
    exact (invariant reach).2
