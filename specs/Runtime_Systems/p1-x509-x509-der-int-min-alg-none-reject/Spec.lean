namespace Autoprize

def PX509DerIntMin5CheckAlg (algId : Nat) (sigValid : Bool) : Bool :=
  decide (algId > 0) && sigValid

def Statement : Prop :=
  ∀ a : Nat, ∀ s : Bool, PX509DerIntMin5CheckAlg a s = true → 0 < a ∧ s = true

end Autoprize
