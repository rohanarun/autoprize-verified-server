namespace Autoprize

def PTls130rttEarly3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PTls130rttEarly3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls130rttEarly3Run n (PTls130rttEarly3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PTls130rttEarly3Run n s = min (s + n) 8

end Autoprize
