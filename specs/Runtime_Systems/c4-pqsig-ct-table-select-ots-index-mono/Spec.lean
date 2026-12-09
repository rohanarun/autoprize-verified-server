namespace Autoprize

structure PCtTableSelect4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PCtTableSelect4Sign (st : PCtTableSelect4KeyState) : Option (Nat × PCtTableSelect4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PCtTableSelect4Sign st = some (i1, st1) →
    PCtTableSelect4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
