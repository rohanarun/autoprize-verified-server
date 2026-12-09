namespace Autoprize

def PX509EkuClient5CheckAlg (algId : Nat) (sigValid : Bool) : Bool :=
  decide (algId > 0) && sigValid

def Statement : Prop :=
  ∀ a : Nat, ∀ s : Bool, PX509EkuClient5CheckAlg a s = true → 0 < a ∧ s = true

end Autoprize
