namespace Autoprize

def PHpkePqCombiner2MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PHpkePqCombiner2MulMod (a % 3329) (b % 3329) = PHpkePqCombiner2MulMod a b

end Autoprize
