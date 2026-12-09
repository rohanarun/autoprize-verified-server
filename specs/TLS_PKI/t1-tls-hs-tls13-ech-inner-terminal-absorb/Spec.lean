namespace Autoprize

def PTls13EchInner1Step (st : Nat) : Nat := if st < 7 then st + 1 else 7

def PTls13EchInner1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13EchInner1Run n (PTls13EchInner1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls13EchInner1Run n 7 = 7

end Autoprize
