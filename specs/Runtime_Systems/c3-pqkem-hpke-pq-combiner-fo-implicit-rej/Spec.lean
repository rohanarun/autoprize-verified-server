namespace Autoprize

def PHpkePqCombiner4Decap (ctMatch : Bool) (ssGood ssReject : Nat) : Nat :=
  if ctMatch then ssGood else ssReject

def Statement : Prop :=
  ∀ ok g r : Nat, g ≠ r →
    (PHpkePqCombiner4Decap true g r = g ∧ PHpkePqCombiner4Decap false g r = r ∧
     PHpkePqCombiner4Decap true g r ≠ PHpkePqCombiner4Decap false g r)

end Autoprize
