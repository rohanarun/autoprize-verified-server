namespace Autoprize

def PWgNoiseInit8WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PWgNoiseInit8WriteEnd v % 2 = 0 ∧ v < PWgNoiseInit8WriteEnd v

end Autoprize
