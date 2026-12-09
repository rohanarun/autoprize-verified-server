namespace Autoprize

def PWsRfc6455Mask1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PWsRfc6455Mask1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsRfc6455Mask1Run n (PWsRfc6455Mask1Step s)

def Statement : Prop :=
  ∀ n : Nat, PWsRfc6455Mask1Run n 6 = 6

end Autoprize
