namespace Autoprize

def PEbpfProfSample9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PEbpfProfSample9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PEbpfProfSample9AppendN k len = len + k

end Autoprize
