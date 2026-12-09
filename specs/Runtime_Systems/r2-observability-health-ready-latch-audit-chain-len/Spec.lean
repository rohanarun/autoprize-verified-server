namespace Autoprize

def PHealthReadyLatch9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PHealthReadyLatch9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PHealthReadyLatch9AppendN k len = len + k

end Autoprize
