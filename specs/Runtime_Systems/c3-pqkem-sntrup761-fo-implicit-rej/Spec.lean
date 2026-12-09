namespace Autoprize

def PSntrup7614Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PSntrup7614Decap true g r = g ∧ PSntrup7614Decap false g r = r ∧
     PSntrup7614Decap true g r ≠ PSntrup7614Decap false g r)

end Autoprize
