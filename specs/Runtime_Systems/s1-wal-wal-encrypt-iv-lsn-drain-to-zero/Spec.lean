namespace Autoprize

def PWalEncryptIvLsn6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalEncryptIvLsn6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalEncryptIvLsn6Drain n n = 0

end Autoprize
