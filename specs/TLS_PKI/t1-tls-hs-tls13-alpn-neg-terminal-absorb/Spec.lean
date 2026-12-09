namespace Autoprize

def PTls13AlpnNeg1Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13AlpnNeg1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13AlpnNeg1Run n (PTls13AlpnNeg1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13AlpnNeg1Run n 5 = 5

end Autoprize
