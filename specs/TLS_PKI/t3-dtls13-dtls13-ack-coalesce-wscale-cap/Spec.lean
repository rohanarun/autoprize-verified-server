namespace Autoprize

def PDtls13AckCoalesce9SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13AckCoalesce9SafeShift sh ≤ 128 ∧ PDtls13AckCoalesce9SafeShift sh ≤ sh

end Autoprize
