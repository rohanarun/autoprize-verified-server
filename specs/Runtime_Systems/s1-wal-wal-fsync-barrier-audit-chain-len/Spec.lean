namespace Autoprize

def PWalFsyncBarrier9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalFsyncBarrier9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalFsyncBarrier9AppendN k len = len + k

end Autoprize
