namespace Autoprize

def Statement : Prop :=
  ∀ (R1 R2 : Nat → Nat → Prop) (a b c : Nat),
    (∀ x y, R1 x y → x ≤ y) → (∀ y z, R2 y z → y ≤ z) →
    R1 a b → R2 b c → a ≤ c

end Autoprize
