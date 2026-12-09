namespace Autoprize

def PTls13PskDhe3Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PTls13PskDhe3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13PskDhe3Run n (PTls13PskDhe3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → PTls13PskDhe3Run n s = min (s + n) 7

end Autoprize
