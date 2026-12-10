namespace Autoprize

def PK1SyscallNetNsVethIso8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 256 then u + ev.2 else u) else u - ev.2

def PK1SyscallNetNsVethIso8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallNetNsVethIso8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 256 → PK1SyscallNetNsVethIso8Run u evs ≤ 256

end Autoprize
