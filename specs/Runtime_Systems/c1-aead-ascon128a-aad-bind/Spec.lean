namespace Autoprize

def PAscon128a3TagInput (epoch aadLen ctLen : Nat) : Nat :=
  (epoch * 17 + aadLen) * 17 + ctLen

def Statement : Prop :=
  ∀ e1 e2 a1 a2 c1 c2 : Nat,
    a1 < 17 → a2 < 17 → c1 < 17 → c2 < 17 →
    PAscon128a3TagInput e1 a1 c1 = PAscon128a3TagInput e2 a2 c2 →
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2

end Autoprize
