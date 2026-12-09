namespace Autoprize

def PWsControlNoFrag3Step (st : Nat) : Nat := if st < 5 then st + 1 else 5

def PWsControlNoFrag3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PWsControlNoFrag3Run n (PWsControlNoFrag3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → PWsControlNoFrag3Run n s = min (s + n) 5

end Autoprize
