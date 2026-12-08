namespace Autoprize

def VClock := Nat → Nat

def vcLe (a b : VClock) : Prop :=
  ∀ r, a r ≤ b r

def mergeVC (a b : VClock) : VClock :=
  fun r => Nat.max (a r) (b r)

def Statement : Prop :=
  ∀ a b : VClock,
    vcLe a (mergeVC a b) ∧
    vcLe b (mergeVC a b) ∧
    (∀ w, vcLe a w → vcLe b w → vcLe (mergeVC a b) w)

end Autoprize