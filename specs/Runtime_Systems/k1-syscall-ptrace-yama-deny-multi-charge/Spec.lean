namespace Autoprize

def PK1SyscallPtraceYamaDeny8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 16 then u + ev.2 else u) else u - ev.2

def PK1SyscallPtraceYamaDeny8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallPtraceYamaDeny8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 16 → PK1SyscallPtraceYamaDeny8Run u evs ≤ 16

end Autoprize
