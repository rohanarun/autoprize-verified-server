namespace Autoprize

def PCtOperatorDiversity9IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, PCtOperatorDiversity9IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
