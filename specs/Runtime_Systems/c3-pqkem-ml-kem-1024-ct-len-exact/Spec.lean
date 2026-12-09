namespace Autoprize

def PMlKem10249CtLen (uLen vLen : Nat) : Nat := 4 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PMlKem10249CtLen u1 v ≤ PMlKem10249CtLen u2 v

end Autoprize
