namespace Autoprize

structure HsFrag where
  totalLen : Nat
  fragOffset : Nat
  fragLen : Nat

def validFrag (f : HsFrag) : Prop :=
  f.fragOffset + f.fragLen ≤ f.totalLen

def coversByte (f : HsFrag) (i : Nat) : Prop :=
  f.fragOffset ≤ i ∧ i < f.fragOffset + f.fragLen

def Statement : Prop :=
  ∀ (totalLen off len1 len2 i : Nat),
    let f1 : HsFrag := { totalLen := totalLen, fragOffset := off, fragLen := len1 }
    let f2 : HsFrag := { totalLen := totalLen, fragOffset := off + len1, fragLen := len2 }
    let merged : HsFrag := { totalLen := totalLen, fragOffset := off, fragLen := len1 + len2 }
    (validFrag f1 → coversByte f1 i → i < totalLen) ∧
    (validFrag f2 →
      validFrag merged ∧
      (coversByte merged i ↔ coversByte f1 i ∨ coversByte f2 i))

end Autoprize