namespace Autoprize

def PDtls13Replay1289SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13Replay1289SafeShift sh ≤ 128 ∧ PDtls13Replay1289SafeShift sh ≤ sh

end Autoprize
