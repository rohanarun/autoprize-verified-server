namespace Autoprize

structure PCtMontgomerySwap4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PCtMontgomerySwap4Sign (st : PCtMontgomerySwap4KeyState) : Option (Nat × PCtMontgomerySwap4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PCtMontgomerySwap4Sign st = some (i1, st1) →
    PCtMontgomerySwap4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
