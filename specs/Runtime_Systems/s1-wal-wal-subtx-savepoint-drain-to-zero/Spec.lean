namespace Autoprize

def PWalSubtxSavepoint6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalSubtxSavepoint6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalSubtxSavepoint6Drain n n = 0

end Autoprize
