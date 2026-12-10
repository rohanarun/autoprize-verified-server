namespace Autoprize

def PK1SyscallPledgeUnveil8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 32 then u + ev.2 else u) else u - ev.2

def PK1SyscallPledgeUnveil8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallPledgeUnveil8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 32 → PK1SyscallPledgeUnveil8Run u evs ≤ 32

end Autoprize
