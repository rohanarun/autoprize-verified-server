namespace Autoprize

def PK1SyscallCgroupPidsMax8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 512 then u + ev.2 else u) else u - ev.2

def PK1SyscallCgroupPidsMax8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallCgroupPidsMax8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 512 → PK1SyscallCgroupPidsMax8Run u evs ≤ 512

end Autoprize
