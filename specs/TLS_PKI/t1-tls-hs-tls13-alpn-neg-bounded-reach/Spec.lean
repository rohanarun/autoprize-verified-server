namespace Autoprize

def PTls13AlpnNeg3Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13AlpnNeg3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13AlpnNeg3Run n (PTls13AlpnNeg3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → PTls13AlpnNeg3Run n s = min (s + n) 5

end Autoprize
