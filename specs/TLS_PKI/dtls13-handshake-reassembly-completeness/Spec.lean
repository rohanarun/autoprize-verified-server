namespace Autoprize

structure FragSpan where
  fragOffset : Nat
  fragLen : Nat

def spanCovers (f : FragSpan) (i : Nat) : Prop :=
  f.fragOffset ≤ i ∧ i < f.fragOffset + f.fragLen

def allCovered (totalLen : Nat) (frags : List FragSpan) : Prop :=
  ∀ i : Nat, i < totalLen → ∃ f ∈ frags, spanCovers f i

def Statement : Prop :=
  ∀ (totalLen : Nat) (frags : List FragSpan),
    0 < totalLen →
    allCovered totalLen frags →
    ∃ f ∈ frags, f.fragOffset = 0 ∧ 0 < f.fragLen

end Autoprize