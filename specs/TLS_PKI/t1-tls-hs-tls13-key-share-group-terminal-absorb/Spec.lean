namespace Autoprize

def PTls13KeyShareGroup1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PTls13KeyShareGroup1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13KeyShareGroup1Run n (PTls13KeyShareGroup1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13KeyShareGroup1Run n 6 = 6

end Autoprize
