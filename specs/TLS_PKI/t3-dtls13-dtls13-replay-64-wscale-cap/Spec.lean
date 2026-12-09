namespace Autoprize

def PDtls13Replay649SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13Replay649SafeShift sh ≤ 64 ∧ PDtls13Replay649SafeShift sh ≤ sh

end Autoprize
