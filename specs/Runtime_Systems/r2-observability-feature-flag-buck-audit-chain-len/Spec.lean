namespace Autoprize

def PFeatureFlagBuck9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PFeatureFlagBuck9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PFeatureFlagBuck9AppendN k len = len + k

end Autoprize
