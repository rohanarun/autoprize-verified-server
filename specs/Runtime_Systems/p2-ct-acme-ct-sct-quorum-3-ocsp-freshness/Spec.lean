namespace Autoprize

def PCtSctQuorum39IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, PCtSctQuorum39IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
