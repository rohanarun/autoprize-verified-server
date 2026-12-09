namespace Autoprize

def PH3ControlUni1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PH3ControlUni1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3ControlUni1Run n (PH3ControlUni1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3ControlUni1Run n 6 = 6

end Autoprize
