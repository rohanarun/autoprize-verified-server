namespace Autoprize

structure PRsaPss20484KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PRsaPss20484Sign (st : PRsaPss20484KeyState) : Option (Nat × PRsaPss20484KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PRsaPss20484Sign st = some (i1, st1) →
    PRsaPss20484Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
