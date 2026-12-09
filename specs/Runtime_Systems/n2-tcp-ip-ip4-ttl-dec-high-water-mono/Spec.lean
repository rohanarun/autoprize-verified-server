namespace Autoprize

def PIp4TtlDec1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIp4TtlDec1Advance (PIp4TtlDec1Advance h s1) s2 ∧
    s1 ≤ PIp4TtlDec1Advance (PIp4TtlDec1Advance h s1) s2 ∧
    s2 ≤ PIp4TtlDec1Advance (PIp4TtlDec1Advance h s1) s2

end Autoprize
