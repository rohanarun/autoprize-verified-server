namespace Autoprize

structure PEd25519Zip2154KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PEd25519Zip2154Sign (st : PEd25519Zip2154KeyState) : Option (Nat × PEd25519Zip2154KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PEd25519Zip2154Sign st = some (i1, st1) →
    PEd25519Zip2154Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
