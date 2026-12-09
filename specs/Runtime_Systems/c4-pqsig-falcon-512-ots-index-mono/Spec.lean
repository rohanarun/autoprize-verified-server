namespace Autoprize

structure PFalcon5124KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PFalcon5124Sign (st : PFalcon5124KeyState) : Option (Nat × PFalcon5124KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PFalcon5124Sign st = some (i1, st1) →
    PFalcon5124Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
