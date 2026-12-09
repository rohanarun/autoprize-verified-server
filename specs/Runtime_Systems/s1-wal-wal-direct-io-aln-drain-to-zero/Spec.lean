namespace Autoprize

def PWalDirectIoAln6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalDirectIoAln6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalDirectIoAln6Drain n n = 0

end Autoprize
