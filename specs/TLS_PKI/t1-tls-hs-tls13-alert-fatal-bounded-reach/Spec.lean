namespace Autoprize

def PTls13AlertFatal3Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PTls13AlertFatal3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13AlertFatal3Run n (PTls13AlertFatal3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → PTls13AlertFatal3Run n s = min (s + n) 5

end Autoprize
