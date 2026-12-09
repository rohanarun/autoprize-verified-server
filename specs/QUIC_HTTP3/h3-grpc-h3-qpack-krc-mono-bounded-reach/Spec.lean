namespace Autoprize

def PH3QpackKrcMono3Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PH3QpackKrcMono3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PH3QpackKrcMono3Run n (PH3QpackKrcMono3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → PH3QpackKrcMono3Run n s = min (s + n) 16

end Autoprize
