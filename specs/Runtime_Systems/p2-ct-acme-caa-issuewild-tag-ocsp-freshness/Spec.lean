namespace Autoprize

def PCaaIssuewildTag9IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, PCaaIssuewildTag9IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
