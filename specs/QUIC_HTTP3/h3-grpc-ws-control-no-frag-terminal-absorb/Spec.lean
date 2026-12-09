namespace Autoprize

def PWsControlNoFrag1Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PWsControlNoFrag1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsControlNoFrag1Run n (PWsControlNoFrag1Step s)

def Statement : Prop :=
  ∀ n : Nat, PWsControlNoFrag1Run n 5 = 5

end Autoprize
