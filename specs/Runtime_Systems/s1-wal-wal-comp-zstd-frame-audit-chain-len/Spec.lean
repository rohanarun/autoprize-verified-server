namespace Autoprize

def PWalCompZstdFrame9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalCompZstdFrame9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalCompZstdFrame9AppendN k len = len + k

end Autoprize
