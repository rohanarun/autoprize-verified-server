namespace Autoprize

def PAes128Ccm83TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 13 + aadLen) * 9 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 13 → a2 < 13 → c1 < 9 → c2 < 9 →
    PAes128Ccm83TagInput e1 a1 c1 = PAes128Ccm83TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
