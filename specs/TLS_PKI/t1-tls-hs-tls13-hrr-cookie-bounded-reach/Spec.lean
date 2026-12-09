namespace Autoprize

def PTls13HrrCookie3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PTls13HrrCookie3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13HrrCookie3Run n (PTls13HrrCookie3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PTls13HrrCookie3Run n s = min (s + n) 8

end Autoprize
