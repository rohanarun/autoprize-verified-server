namespace Autoprize

def PWalDirectIoAln9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PWalDirectIoAln9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PWalDirectIoAln9AppendN k len = len + k

end Autoprize
