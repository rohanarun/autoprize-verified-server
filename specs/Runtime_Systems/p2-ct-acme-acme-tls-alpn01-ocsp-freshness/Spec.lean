namespace Autoprize

def PAcmeTlsAlpn019IsFresh (now thisUpd nextUpd : Nat) : Bool :=
  decide (thisUpd ≤ now ∧ now ≤ nextUpd)

def Statement : Prop :=
  ∀ now t1 t2 : Nat, PAcmeTlsAlpn019IsFresh now t1 t2 = true → t1 ≤ t2

end Autoprize
