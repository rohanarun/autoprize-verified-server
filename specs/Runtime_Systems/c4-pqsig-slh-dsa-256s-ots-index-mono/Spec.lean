namespace Autoprize

structure PSlhDsa256s4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PSlhDsa256s4Sign (st : PSlhDsa256s4KeyState) : Option (Nat × PSlhDsa256s4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PSlhDsa256s4Sign st = some (i1, st1) →
    PSlhDsa256s4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
