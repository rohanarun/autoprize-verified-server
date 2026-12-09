namespace Autoprize

def PWalFsyncBarrier6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalFsyncBarrier6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalFsyncBarrier6Drain n n = 0

end Autoprize
