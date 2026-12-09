namespace Autoprize

structure PLmsHssOts4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PLmsHssOts4Sign (st : PLmsHssOts4KeyState) : Option (Nat × PLmsHssOts4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PLmsHssOts4Sign st = some (i1, st1) →
    PLmsHssOts4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
