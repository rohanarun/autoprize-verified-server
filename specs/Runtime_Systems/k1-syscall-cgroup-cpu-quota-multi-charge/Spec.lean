namespace Autoprize

def PK1SyscallCgroupCpuQuota8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 100000 then u + ev.2 else u) else u - ev.2

def PK1SyscallCgroupCpuQuota8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallCgroupCpuQuota8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 100000 → PK1SyscallCgroupCpuQuota8Run u evs ≤ 100000

end Autoprize
