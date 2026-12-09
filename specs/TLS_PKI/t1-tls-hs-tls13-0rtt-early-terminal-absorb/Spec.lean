namespace Autoprize

def PTls130rttEarly1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PTls130rttEarly1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls130rttEarly1Run n (PTls130rttEarly1Step s)

def Statement : Prop :=
  ∀ n : Nat, PTls130rttEarly1Run n 8 = 8

end Autoprize
