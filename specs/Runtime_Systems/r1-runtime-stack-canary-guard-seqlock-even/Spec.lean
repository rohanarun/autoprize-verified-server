namespace Autoprize

def PStackCanaryGuard8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PStackCanaryGuard8WriteEnd v % 2 = 0 ∧ v < PStackCanaryGuard8WriteEnd v

end Autoprize
