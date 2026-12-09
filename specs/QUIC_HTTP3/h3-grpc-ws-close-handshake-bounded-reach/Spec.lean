namespace Autoprize

def PWsCloseHandshake3Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PWsCloseHandshake3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsCloseHandshake3Run n (PWsCloseHandshake3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → PWsCloseHandshake3Run n s = min (s + n) 5

end Autoprize
