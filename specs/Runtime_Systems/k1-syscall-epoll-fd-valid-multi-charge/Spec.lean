namespace Autoprize

def PK1SyscallEpollFdValid8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 4096 then u + ev.2 else u) else u - ev.2

def PK1SyscallEpollFdValid8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallEpollFdValid8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 4096 → PK1SyscallEpollFdValid8Run u evs ≤ 4096

end Autoprize
