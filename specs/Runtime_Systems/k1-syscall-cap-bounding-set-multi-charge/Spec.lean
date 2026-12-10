namespace Autoprize

def PK1SyscallCapBoundingSet8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 41 then u + ev.2 else u) else u - ev.2

def PK1SyscallCapBoundingSet8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallCapBoundingSet8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 41 → PK1SyscallCapBoundingSet8Run u evs ≤ 41

end Autoprize
