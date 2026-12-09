namespace Autoprize

def PAegis2563TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 33 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 33 → a2 < 33 → c1 < 17 → c2 < 17 →
    PAegis2563TagInput e1 a1 c1 = PAegis2563TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
