namespace Autoprize

structure TxnCommit where
  snapTs : Nat
  commitTs : Nat

def Concurrent (t1 t2 : TxnCommit) : Prop :=
  t1.snapTs < t2.commitTs ∧ t2.snapTs < t1.commitTs

def ValidFCW (t1 t2 : TxnCommit) : Prop :=
  t1.snapTs < t1.commitTs ∧
  t2.snapTs < t2.commitTs ∧
  ((t1.commitTs ≤ t2.snapTs) ∨ (t2.commitTs ≤ t1.snapTs))

def Statement : Prop :=
  ∀ t1 t2 : TxnCommit,
    ValidFCW t1 t2 → ¬ Concurrent t1 t2

end Autoprize