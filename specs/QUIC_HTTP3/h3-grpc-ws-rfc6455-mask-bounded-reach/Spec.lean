namespace Autoprize

def PWsRfc6455Mask3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PWsRfc6455Mask3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsRfc6455Mask3Run n (PWsRfc6455Mask3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PWsRfc6455Mask3Run n s = min (s + n) 6

end Autoprize
