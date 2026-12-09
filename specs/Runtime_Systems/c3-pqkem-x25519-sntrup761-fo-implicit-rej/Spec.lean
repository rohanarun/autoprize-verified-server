namespace Autoprize

def PX25519Sntrup7614Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PX25519Sntrup7614Decap true g r = g ∧ PX25519Sntrup7614Decap false g r = r ∧
     PX25519Sntrup7614Decap true g r ≠ PX25519Sntrup7614Decap false g r)

end Autoprize
