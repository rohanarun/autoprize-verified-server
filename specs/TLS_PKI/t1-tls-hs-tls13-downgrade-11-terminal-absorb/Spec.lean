namespace Autoprize

def PTls13Downgrade111Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13Downgrade111Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13Downgrade111Run n (PTls13Downgrade111Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13Downgrade111Run n 5 = 5

end Autoprize
