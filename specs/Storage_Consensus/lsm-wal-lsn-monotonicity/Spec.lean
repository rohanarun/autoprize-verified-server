namespace Autoprize

structure WalRecord where
  lsn : Nat
  payload : Nat

structure WalState where
  nextLsn : Nat
  records : List WalRecord

def StrictlyIncreasingLsn : List WalRecord → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.lsn < b.lsn ∧ StrictlyIncreasingLsn (b :: rest)

def AllBelow (bound : Nat) (rs : List WalRecord) : Prop :=
  ∀ r, r ∈ rs → r.lsn < bound

inductive WalStep : WalState → WalState → Prop
  | append (s : WalState) (p : Nat) :
      WalStep s ⟨s.nextLsn + 1, s.records ++ [⟨s.nextLsn, p⟩]⟩
  | truncatePrefix (s : WalState) (k : Nat) :
      WalStep s ⟨s.nextLsn, s.records.drop k⟩

inductive WalReach : WalState → WalState → Prop
  | refl (s : WalState) : WalReach s s
  | step {s1 s2 s3 : WalState} : WalReach s1 s2 → WalStep s2 s3 → WalReach s1 s3

def Statement : Prop :=
  ∀ s : WalState,
    WalReach ⟨0, []⟩ s →
    StrictlyIncreasingLsn s.records ∧ AllBelow s.nextLsn s.records

end Autoprize