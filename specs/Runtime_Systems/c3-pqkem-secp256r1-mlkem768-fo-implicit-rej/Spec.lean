namespace Autoprize

def PSecp256r1Mlkem7684Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PSecp256r1Mlkem7684Decap true g r = g ∧ PSecp256r1Mlkem7684Decap false g r = r ∧
     PSecp256r1Mlkem7684Decap true g r ≠ PSecp256r1Mlkem7684Decap false g r)

end Autoprize
