namespace Autoprize

def PHazardPtrRetire8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PHazardPtrRetire8WriteEnd v % 2 = 0 ∧ v < PHazardPtrRetire8WriteEnd v

end Autoprize
