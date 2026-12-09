namespace Autoprize

def PPromCounterMono9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PPromCounterMono9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PPromCounterMono9AppendN k len = len + k

end Autoprize
