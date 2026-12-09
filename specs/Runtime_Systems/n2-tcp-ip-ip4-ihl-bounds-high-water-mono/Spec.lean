namespace Autoprize

def PIp4IhlBounds1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIp4IhlBounds1Advance (PIp4IhlBounds1Advance h s1) s2 ∧
    s1 ≤ PIp4IhlBounds1Advance (PIp4IhlBounds1Advance h s1) s2 ∧
    s2 ≤ PIp4IhlBounds1Advance (PIp4IhlBounds1Advance h s1) s2

end Autoprize
