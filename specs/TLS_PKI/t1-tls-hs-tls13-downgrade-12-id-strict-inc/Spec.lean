namespace Autoprize

def PTls13Downgrade125NextId (id : Nat) : Nat := id + 2

def PTls13Downgrade125AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13Downgrade125AllocN n (PTls13Downgrade125NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13Downgrade125AllocN n id = id + 2 * n ∧ PTls13Downgrade125AllocN n id % 2 = id % 2

end Autoprize
