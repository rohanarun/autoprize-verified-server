namespace Autoprize

def P2pcAtomicCommit9IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, P2pcAtomicCommit9IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
