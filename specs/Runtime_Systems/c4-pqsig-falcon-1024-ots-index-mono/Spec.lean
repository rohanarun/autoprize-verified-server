namespace Autoprize

structure PFalcon10244KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PFalcon10244Sign (st : PFalcon10244KeyState) : Option (Nat × PFalcon10244KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PFalcon10244Sign st = some (i1, st1) →
    PFalcon10244Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
