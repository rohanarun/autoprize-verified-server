namespace Autoprize

def PWalReplSlotPin6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PWalReplSlotPin6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PWalReplSlotPin6Drain n n = 0

end Autoprize
