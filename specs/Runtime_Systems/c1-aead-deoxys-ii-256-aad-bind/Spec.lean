namespace Autoprize

def PDeoxysIi2563TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 16 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 16 → a2 < 16 → c1 < 17 → c2 < 17 →
    PDeoxysIi2563TagInput e1 a1 c1 = PDeoxysIi2563TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
