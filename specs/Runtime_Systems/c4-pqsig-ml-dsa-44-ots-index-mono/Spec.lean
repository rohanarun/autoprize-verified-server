namespace Autoprize

structure PMlDsa444KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PMlDsa444Sign (st : PMlDsa444KeyState) : Option (Nat × PMlDsa444KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PMlDsa444Sign st = some (i1, st1) →
    PMlDsa444Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
