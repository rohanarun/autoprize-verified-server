namespace Autoprize

def PXchacha20Poly13053TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 25 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 25 → a2 < 25 → c1 < 17 → c2 < 17 →
    PXchacha20Poly13053TagInput e1 a1 c1 = PXchacha20Poly13053TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
