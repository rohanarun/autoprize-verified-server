namespace Autoprize

def PDtls13Replay2569SafeShift (sh : Nat) : Nat := min sh 256

def Statement : Prop :=
  ∀ sh : Nat, PDtls13Replay2569SafeShift sh ≤ 256 ∧ PDtls13Replay2569SafeShift sh ≤ sh

end Autoprize
