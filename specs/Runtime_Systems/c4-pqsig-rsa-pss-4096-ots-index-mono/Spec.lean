namespace Autoprize

structure PRsaPss40964KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PRsaPss40964Sign (st : PRsaPss40964KeyState) : Option (Nat × PRsaPss40964KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PRsaPss40964Sign st = some (i1, st1) →
    PRsaPss40964Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
