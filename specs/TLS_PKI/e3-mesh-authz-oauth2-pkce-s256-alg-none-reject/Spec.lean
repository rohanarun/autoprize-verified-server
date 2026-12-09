namespace Autoprize

def POauth2PkceS2565CheckAlg (algId : Nat) (sigValid : Bool) : Bool :=
  decide (algId > 0) && sigValid

def Statement : Prop :=
  ∀ a : Nat, ∀ s : Bool, POauth2PkceS2565CheckAlg a s = true → 0 < a ∧ s = true

end Autoprize
