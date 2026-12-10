namespace Autoprize

def PK1SyscallSigmaskAsync8Op (u : Nat) (ev : Bool × Nat) : Nat :=
  if ev.1 then (if u + ev.2 ≤ 64 then u + ev.2 else u) else u - ev.2

def PK1SyscallSigmaskAsync8Run (u : Nat) (evs : List (Bool × Nat)) : Nat := evs.foldl PK1SyscallSigmaskAsync8Op u

def Statement : Prop :=
  ∀ evs : List (Bool × Nat), ∀ u : Nat, u ≤ 64 → PK1SyscallSigmaskAsync8Run u evs ≤ 64

end Autoprize
