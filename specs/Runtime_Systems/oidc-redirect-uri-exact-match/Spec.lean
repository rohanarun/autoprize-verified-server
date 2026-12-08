namespace Autoprize

def allowRedirect (registered : List (List Nat)) (reqUri : List Nat) : Bool :=
  decide (reqUri ∈ registered)

def Statement : Prop :=
  (∀ (registered : List (List Nat)) (reqUri : List Nat),
    allowRedirect registered reqUri = true ↔ reqUri ∈ registered) ∧
  (∀ (base extra : List Nat),
    extra ≠ [] → allowRedirect [base] (base ++ extra) = false)

end Autoprize