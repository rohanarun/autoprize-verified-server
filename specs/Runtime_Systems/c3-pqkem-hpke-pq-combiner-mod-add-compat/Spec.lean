namespace Autoprize

def PHpkePqCombiner1AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PHpkePqCombiner1AddMod (a % 3329) (b % 3329) = PHpkePqCombiner1AddMod a b

end Autoprize
