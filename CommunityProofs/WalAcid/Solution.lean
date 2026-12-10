-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #86)
-- Auto-wired verbatim from specs/Storage_Consensus/wal-crash-recovery-acid/Solution.lean (sha256:00d9b478183b3080)

import CommunityProofs.WalAcid.Spec

namespace Community.WalAcid

open Autoprize

private def writeAt (sel : Nat → Bool) (key acc : Nat) : WalRec → Nat
  | .write t k v => if k = key ∧ sel t = true then v else acc
  | _ => acc

private def replay (sel : Nat → Bool) (w : List WalRec) (k a : Nat) :=
  w.foldl (writeAt sel k) a

private theorem snoc (sel : Nat → Bool) (w : List WalRec) (r : WalRec) (k a : Nat) :
    replay sel (w ++ [r]) k a = writeAt sel k (replay sel w k a) r := by
  simp [replay, List.foldl_append]

private def storeWrite (sel : Nat → Bool) (st : Nat → Nat) : WalRec → Nat → Nat
  | .write t k v => if sel t then upd st k v else st
  | _ => st

private theorem project (sel : Nat → Bool) (w : List WalRec) (st : Nat → Nat) (k : Nat) :
    w.foldl (storeWrite sel) st k = replay sel w k (st k) := by
  induction w generalizing st with
  | nil => rfl
  | cons r w ih =>
    rw [List.foldl_cons, ih]
    change replay sel w k (storeWrite sel st r k) = replay sel w k (writeAt sel k (st k) r)
    congr 1
    cases r with
    | write t j v => cases e : sel t <;> simp [storeWrite,writeAt,upd,e,eq_comm]
    | _ => rfl

private theorem recovery (s : State) (k : Nat) :
    recover s k = replay (isCommitted s.wal) s.wal k (s.checkpoint k) :=
  project _ _ _ _

private def Wrote (t k : Nat) (w : List WalRec) := ∃ v, WalRec.write t k v ∈ w

private theorem agree (w : List WalRec) (k : Nat) (p q : Nat → Bool) (a : Nat)
    (h : ∀ t v, WalRec.write t k v ∈ w → p t = q t) : replay p w k a = replay q w k a := by
  induction w generalizing a with
  | nil => rfl
  | cons rec w ih =>
    change replay p w k (writeAt p k a rec) = replay q w k (writeAt q k a rec)
    rw [ih _ (fun t v hv => h t v (by simp [hv]))]
    congr 1
    cases rec with
    | write t j v =>
      by_cases e : j=k
      · subst j; simp [writeAt,h t v (by simp)]
      · simp [writeAt,e]
    | _ => rfl

private theorem emptyReplay (w : List WalRec) (k a : Nat) : replay (fun _ => false) w k a = a := by
  induction w generalizing a with
  | nil => rfl
  | cons r w ih =>
    change replay _ w k (writeAt _ k a r) = _
    rw [ih]
    cases r <;> simp [writeAt]

private def onlyTx (t u : Nat) := u == t

private theorem commitHistory (w : List WalRec) (t : Nat) (hist : Nat → Nat) (k : Nat) :
    w.foldl (fun st r => match r with
      | .write u j v => if u = t then upd st j v else st
      | _ => st) hist k = replay (onlyTx t) w k (hist k) := by
  rw [← project]
  have eq : (fun (st : Nat → Nat) (r : WalRec) => match r with
    | .write u j v => if u = t then upd st j v else st
    | _ => st) = storeWrite (onlyTx t) := by
    funext st r; cases r <;> simp [storeWrite,onlyTx]
  rw [eq]

private structure Good (s : State) (hist : Nat → Nat) : Prop where
  correct : ∀ k, recover s k = hist k
  uncommitted : ∀ t, s.closed t = false → isCommitted s.wal t = false
  latest : ∀ t k, s.closed t = false → Wrote t k s.wal →
    ∀ (sel : Nat → Bool), sel t = true → ∀ a b, replay sel s.wal k a = replay (onlyTx t) s.wal k b

private theorem invariant {s : State} {hist : Nat → Nat} (trace : Trace s hist) : Good s hist := by
  induction trace with
  | init => exact ⟨fun _ => rfl, fun _ _ => rfl, by simp [Wrote,initState]⟩
  | flushPage _ _ ih => exact ⟨ih.correct, ih.uncommitted, ih.latest⟩
  | crash _ ih => exact ⟨ih.correct, ih.uncommitted, ih.latest⟩
  | checkpointSync _ _ ih =>
    exact ⟨ih.correct, fun _ _ => rfl, by simp [Wrote]⟩
  | @writeTx s hist tx j val hopen isolation _ ih =>
    have selected : isCommitted (s.wal ++ [.write tx j val]) = isCommitted s.wal := by
      funext u; simp [isCommitted]
    constructor
    · intro k
      rw [recovery]
      dsimp only
      rw [selected,snoc,writeAt]
      simpa [ih.uncommitted tx hopen] using (recovery s k).symm.trans (ih.correct k)
    · exact fun u ho => selected ▸ ih.uncommitted u ho
    · intro t k ho wrote sel on a b
      obtain ⟨v,hv⟩ := wrote
      change WalRec.write t k v ∈ s.wal ++ [.write tx j val] at hv
      simp only [List.mem_append,List.mem_singleton] at hv
      simp only [snoc,writeAt]
      by_cases eq : j=k
      · subst j
        by_cases ht : t=tx
        · subst t; simp [on,onlyTx]
        · rcases hv with old | ne
          · have := isolation t v old ht
            simp_all
          · cases ne; contradiction
      · rcases hv with old | ne
        · simpa [eq] using ih.latest t k ho ⟨v,old⟩ sel on a b
        · cases ne; contradiction
  | @abortTx s hist tx hopen _ ih =>
    have selected : isCommitted (s.wal ++ [.abort tx]) = isCommitted s.wal := by
      funext u; simp [isCommitted]
    constructor
    · intro k; rw [recovery]; dsimp only; rw [selected,snoc]
      exact (recovery s k).symm.trans (ih.correct k)
    · intro t ht
      change (if t=tx then true else s.closed t) = false at ht
      split at ht
      · contradiction
      · exact selected ▸ ih.uncommitted t ht
    · intro t k ht hw sel on a b
      change (if t=tx then true else s.closed t) = false at ht
      have ho : s.closed t = false := by split at ht <;> simp_all
      obtain ⟨v, hv⟩ := hw
      change WalRec.write t k v ∈ s.wal ++ [.abort tx] at hv
      simp at hv
      simp only [snoc,writeAt]
      exact ih.latest t k ho ⟨v,hv⟩ sel on a b
  | @commitTx s hist tx hopen _ ih =>
    let sel := isCommitted (s.wal ++ [.commit tx])
    have update (u : Nat) : sel u = (isCommitted s.wal u || (tx == u)) := by
      simp [sel,isCommitted]
    constructor
    · intro k
      rw [recovery]; dsimp only; rw [snoc]
      apply Eq.trans _ (commitHistory s.wal tx hist k).symm
      change replay sel s.wal k (s.checkpoint k) = replay (onlyTx tx) s.wal k (hist k)
      by_cases hw : Wrote tx k s.wal
      · exact ih.latest tx k hopen hw sel (by simp [update]) _ _
      · have off (t v : Nat) (hv : WalRec.write t k v ∈ s.wal) : t ≠ tx := by
          intro eq; subst t; exact hw ⟨v,hv⟩
        rw [agree _ _ sel (isCommitted s.wal) _ (by intro t v h; simp [update,Ne.symm (off t v h)]),
            agree _ _ (onlyTx tx) (fun _ => false) _ (by intro t v h; simp [onlyTx,off t v h]), emptyReplay]
        exact (recovery s k).symm.trans (ih.correct k)
    · intro t ht
      change (if t=tx then true else s.closed t) = false at ht
      change sel t = false
      split at ht
      · contradiction
      · rename_i ne; simp [update,Ne.symm ne,ih.uncommitted _ ht]
    · intro t k ht hw other on a b
      change (if t=tx then true else s.closed t) = false at ht
      have ho : s.closed t = false := by split at ht <;> simp_all
      obtain ⟨v,hv⟩ := hw
      change WalRec.write t k v ∈ s.wal ++ [.commit tx] at hv
      simp at hv
      simp only [snoc,writeAt]
      exact ih.latest t k ho ⟨v,hv⟩ other on a b

theorem solution : Autoprize.Statement := by
  intro s hist trace
  exact (invariant trace).correct

end Community.WalAcid
