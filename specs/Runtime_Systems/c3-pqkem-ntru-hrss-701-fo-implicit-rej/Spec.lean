namespace Autoprize

def PNtruHrss7014Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PNtruHrss7014Decap true g r = g ∧ PNtruHrss7014Decap false g r = r ∧
     PNtruHrss7014Decap true g r ≠ PNtruHrss7014Decap false g r)

end Autoprize
