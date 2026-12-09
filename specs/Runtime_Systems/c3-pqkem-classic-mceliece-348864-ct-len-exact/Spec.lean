namespace Autoprize

def PClassicMceliece3488649CtLen (uLen vLen : Nat) : Nat := 4 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PClassicMceliece3488649CtLen u1 v ≤ PClassicMceliece3488649CtLen u2 v

end Autoprize
