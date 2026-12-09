namespace Autoprize

def PSecp384r1Mlkem10244Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PSecp384r1Mlkem10244Decap true g r = g ∧ PSecp384r1Mlkem10244Decap false g r = r ∧
     PSecp384r1Mlkem10244Decap true g r ≠ PSecp384r1Mlkem10244Decap false g r)

end Autoprize
