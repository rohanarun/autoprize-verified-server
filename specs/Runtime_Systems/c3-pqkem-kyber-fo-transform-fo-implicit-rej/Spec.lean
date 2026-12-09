namespace Autoprize

def PKyberFoTransform4Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PKyberFoTransform4Decap true g r = g ∧ PKyberFoTransform4Decap false g r = r ∧
     PKyberFoTransform4Decap true g r ≠ PKyberFoTransform4Decap false g r)

end Autoprize
