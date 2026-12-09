namespace Autoprize

def PDtls13RecordMask9SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13RecordMask9SafeShift sh ≤ 128 ∧ PDtls13RecordMask9SafeShift sh ≤ sh

end Autoprize
