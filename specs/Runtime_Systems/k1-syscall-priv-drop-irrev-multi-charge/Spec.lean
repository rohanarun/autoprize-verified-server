namespace Autoprize

def PK1SyscallPrivDropIrrev8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 1000 then u + ev.2 else u) else u - ev.2

def PK1SyscallPrivDropIrrev8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallPrivDropIrrev8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 1000 → PK1SyscallPrivDropIrrev8Run u evs ≤ 1000

end Autoprize
