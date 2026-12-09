namespace Autoprize

structure PMlDsa654KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PMlDsa654Sign (st : PMlDsa654KeyState) : Option (Nat × PMlDsa654KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PMlDsa654Sign st = some (i1, st1) →
    PMlDsa654Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
