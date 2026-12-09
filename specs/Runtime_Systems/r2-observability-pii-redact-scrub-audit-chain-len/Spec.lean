namespace Autoprize

def PPiiRedactScrub9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PPiiRedactScrub9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PPiiRedactScrub9AppendN k len = len + k

end Autoprize
