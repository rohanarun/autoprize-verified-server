namespace Autoprize

def PDtls13AntiAmp9SafeShift (sh : Nat) : Nat := min sh 3

def Statement : Prop :=
  ∀ sh : Nat, PDtls13AntiAmp9SafeShift sh ≤ 3 ∧ PDtls13AntiAmp9SafeShift sh ≤ sh

end Autoprize
