namespace Autoprize

def PK1SyscallPidNsIsolation8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 1024 then u + ev.2 else u) else u - ev.2

def PK1SyscallPidNsIsolation8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallPidNsIsolation8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 1024 → PK1SyscallPidNsIsolation8Run u evs ≤ 1024

end Autoprize
