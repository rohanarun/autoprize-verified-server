namespace Autoprize

def PTls13PskOnly1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13PskOnly1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13PskOnly1Run n (PTls13PskOnly1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13PskOnly1Run n 6 = 6

end Autoprize
