namespace Autoprize

def PH3QpackDecStream1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PH3QpackDecStream1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackDecStream1Run n (PH3QpackDecStream1Step s)

def Statement : Prop :=
  ∀ n : Nat, PH3QpackDecStream1Run n 8 = 8

end Autoprize
