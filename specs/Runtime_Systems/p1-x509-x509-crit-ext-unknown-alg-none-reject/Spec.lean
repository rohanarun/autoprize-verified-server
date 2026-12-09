namespace Autoprize

def PX509CritExtUnknown5CheckAlg (algId : Nat) (sigValid : Bool) : Bool :=
  decide (algId > 0) && sigValid

def Statement : Prop :=
  ∀ a : Nat, ∀ s : Bool, PX509CritExtUnknown5CheckAlg a s = true → 0 < a ∧ s = true

end Autoprize
