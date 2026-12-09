namespace Autoprize

def PWgCookieMac28WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PWgCookieMac28WriteEnd v % 2 = 0 ∧ v < PWgCookieMac28WriteEnd v

end Autoprize
