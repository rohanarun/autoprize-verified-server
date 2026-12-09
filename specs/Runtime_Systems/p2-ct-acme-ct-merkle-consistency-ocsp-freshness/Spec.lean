namespace Autoprize

def PCtMerkleConsistency9IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, PCtMerkleConsistency9IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
