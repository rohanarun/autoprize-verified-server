namespace Autoprize

def PD1CodecCborIndefClose2ValidScalar (cp : Nat) : Bool :=
  decide (cp ≤ 1114111 ∧ ¬ (55296 ≤ cp ∧ cp ≤ 57343))

def Statement : Prop :=
  ∀ cp : Nat, 55296 ≤ cp → cp ≤ 57343 → PD1CodecCborIndefClose2ValidScalar cp = false

end Autoprize
