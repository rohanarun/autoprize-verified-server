namespace Autoprize

def PClassicMceliece3488644Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PClassicMceliece3488644Decap true g r = g ∧ PClassicMceliece3488644Decap false g r = r ∧
     PClassicMceliece3488644Decap true g r ≠ PClassicMceliece3488644Decap false g r)

end Autoprize
