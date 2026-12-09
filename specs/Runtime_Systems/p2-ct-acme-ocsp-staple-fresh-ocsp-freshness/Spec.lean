namespace Autoprize

def POcspStapleFresh9IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, POcspStapleFresh9IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
