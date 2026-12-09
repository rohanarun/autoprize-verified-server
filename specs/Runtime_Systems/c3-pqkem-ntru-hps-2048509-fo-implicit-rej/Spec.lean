namespace Autoprize

def PNtruHps20485094Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PNtruHps20485094Decap true g r = g ∧ PNtruHps20485094Decap false g r = r ∧
     PNtruHps20485094Decap true g r ≠ PNtruHps20485094Decap false g r)

end Autoprize
