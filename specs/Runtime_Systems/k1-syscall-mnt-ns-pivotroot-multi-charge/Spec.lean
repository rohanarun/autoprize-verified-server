namespace Autoprize

def PK1SyscallMntNsPivotroot8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 256 then u + ev.2 else u) else u - ev.2

def PK1SyscallMntNsPivotroot8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallMntNsPivotroot8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 256 → PK1SyscallMntNsPivotroot8Run u evs ≤ 256

end Autoprize
