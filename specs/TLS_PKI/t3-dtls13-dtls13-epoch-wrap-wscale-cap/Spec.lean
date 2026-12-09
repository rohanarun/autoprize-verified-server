namespace Autoprize

def PDtls13EpochWrap9SafeShift (sh : Nat) : Nat := min sh 65535

def Statement : Prop :=
  ∀ sh : Nat, PDtls13EpochWrap9SafeShift sh ≤ 65535 ∧ PDtls13EpochWrap9SafeShift sh ≤ sh

end Autoprize
