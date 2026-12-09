namespace Autoprize

def PWalDoublewriteBuf6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalDoublewriteBuf6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalDoublewriteBuf6Drain n n = 0

end Autoprize
