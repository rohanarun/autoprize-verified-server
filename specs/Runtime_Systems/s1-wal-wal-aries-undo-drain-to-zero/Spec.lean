namespace Autoprize

def PWalAriesUndo6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalAriesUndo6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalAriesUndo6Drain n n = 0

end Autoprize
