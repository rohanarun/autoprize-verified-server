namespace Autoprize

def PWsRfc6455Mask7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PWsRfc6455Mask7UpdateGoaway (PWsRfc6455Mask7UpdateGoaway c p1) p2 ≤ c ∧
    PWsRfc6455Mask7UpdateGoaway (PWsRfc6455Mask7UpdateGoaway c p1) p2 ≤ p1 ∧
    PWsRfc6455Mask7UpdateGoaway (PWsRfc6455Mask7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
