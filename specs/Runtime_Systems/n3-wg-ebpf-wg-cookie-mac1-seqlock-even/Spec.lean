namespace Autoprize

def PWgCookieMac18WriteEnd (v : Nat) : Nat := (v + 1) + 1

def Statement : Prop :=
  ∀ v : Nat, v % 2 = 0 →
    (v + 1) % 2 = 1 ∧ PWgCookieMac18WriteEnd v % 2 = 0 ∧ v < PWgCookieMac18WriteEnd v

end Autoprize
