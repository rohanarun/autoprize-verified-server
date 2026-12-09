namespace Autoprize

structure PEcdsaP256Rfc69794KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PEcdsaP256Rfc69794Sign (st : PEcdsaP256Rfc69794KeyState) : Option (Nat × PEcdsaP256Rfc69794KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PEcdsaP256Rfc69794Sign st = some (i1, st1) →
    PEcdsaP256Rfc69794Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
