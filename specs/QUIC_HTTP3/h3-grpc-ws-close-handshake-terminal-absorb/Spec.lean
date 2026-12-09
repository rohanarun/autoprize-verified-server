namespace Autoprize

def PWsCloseHandshake1Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PWsCloseHandshake1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsCloseHandshake1Run n (PWsCloseHandshake1Step s)

def Statement : Prop :=
  ∀ n : Nat, PWsCloseHandshake1Run n 5 = 5

end Autoprize
