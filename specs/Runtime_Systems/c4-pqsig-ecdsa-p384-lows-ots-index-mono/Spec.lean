namespace Autoprize

structure PEcdsaP384Lows4KeyState where
  nextIdx : Nat
  maxLeaves : Nat

def PEcdsaP384Lows4Sign (st : PEcdsaP384Lows4KeyState) : Option (Nat × PEcdsaP384Lows4KeyState) :=
  if st.nextIdx < st.maxLeaves then
    some (st.nextIdx, { st with nextIdx := st.nextIdx + 1 })
  else none

def Statement : Prop :=
  ∀ st st1 st2 i1 i2,
    PEcdsaP384Lows4Sign st = some (i1, st1) →
    PEcdsaP384Lows4Sign st1 = some (i2, st2) →
    i1 < i2 ∧ i2 < st.maxLeaves

end Autoprize
