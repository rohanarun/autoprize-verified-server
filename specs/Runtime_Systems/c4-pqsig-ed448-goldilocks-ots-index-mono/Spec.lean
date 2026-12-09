namespace Autoprize

structure PEd448Goldilocks4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PEd448Goldilocks4Sign (st : PEd448Goldilocks4KeyState) : Option (Nat × PEd448Goldilocks4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PEd448Goldilocks4Sign st = some (i1, st1) →
    PEd448Goldilocks4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
