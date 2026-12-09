namespace Autoprize

def PX509SanWildcard5CheckAlg (algId : Nat) (sigValid : Bool) : Bool :=
  decide (algId > 0) && sigValid

def Statement : Prop :=
  ∀ a : Nat, ∀ s : Bool, PX509SanWildcard5CheckAlg a s = true → 0 < a ∧ s = true

end Autoprize
