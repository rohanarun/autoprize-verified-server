namespace Autoprize

def PK1SyscallUserNsUidMap8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 65536 then u + ev.2 else u) else u - ev.2

def PK1SyscallUserNsUidMap8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallUserNsUidMap8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 65536 → PK1SyscallUserNsUidMap8Run u evs ≤ 65536

end Autoprize
