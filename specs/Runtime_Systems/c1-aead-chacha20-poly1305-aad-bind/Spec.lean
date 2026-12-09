namespace Autoprize

def PChacha20Poly13053TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 13 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 13 → a2 < 13 → c1 < 17 → c2 < 17 →
    PChacha20Poly13053TagInput e1 a1 c1 = PChacha20Poly13053TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
