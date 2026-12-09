namespace Autoprize

def PTls13EchInner3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PTls13EchInner3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13EchInner3Run n (PTls13EchInner3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PTls13EchInner3Run n s = min (s + n) 7

end Autoprize
