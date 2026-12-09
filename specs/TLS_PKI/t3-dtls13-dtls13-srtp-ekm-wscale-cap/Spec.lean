namespace Autoprize

def PDtls13SrtpEkm9SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13SrtpEkm9SafeShift sh ≤ 128 ∧ PDtls13SrtpEkm9SafeShift sh ≤ sh

end Autoprize
