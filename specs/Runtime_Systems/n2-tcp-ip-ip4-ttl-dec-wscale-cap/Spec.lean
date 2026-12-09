namespace Autoprize

def PIp4TtlDec9SafeShift (sh : Nat) : Nat := min sh 255

def Statement : Prop :=
  ∀ sh : Nat, PIp4TtlDec9SafeShift sh ≤ 255 ∧ PIp4TtlDec9SafeShift sh ≤ sh

end Autoprize
