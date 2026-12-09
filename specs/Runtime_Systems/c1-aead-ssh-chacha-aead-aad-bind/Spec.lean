namespace Autoprize

def PSshChachaAead3TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 9 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 9 → a2 < 9 → c1 < 17 → c2 < 17 →
    PSshChachaAead3TagInput e1 a1 c1 = PSshChachaAead3TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
