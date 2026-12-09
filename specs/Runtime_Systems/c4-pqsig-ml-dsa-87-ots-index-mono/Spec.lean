namespace Autoprize

structure PMlDsa874KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PMlDsa874Sign (st : PMlDsa874KeyState) : Option (Nat × PMlDsa874KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PMlDsa874Sign st = some (i1, st1) →
    PMlDsa874Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
