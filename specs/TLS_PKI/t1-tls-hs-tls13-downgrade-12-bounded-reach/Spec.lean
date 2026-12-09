namespace Autoprize

def PTls13Downgrade123Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13Downgrade123Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13Downgrade123Run n (PTls13Downgrade123Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → PTls13Downgrade123Run n s = min (s + n) 5

end Autoprize
