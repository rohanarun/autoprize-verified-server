namespace Autoprize

def PMlKem5129CtLen (uLen vLen : Nat) : Nat := 2 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PMlKem5129CtLen u1 v ≤ PMlKem5129CtLen u2 v

end Autoprize
