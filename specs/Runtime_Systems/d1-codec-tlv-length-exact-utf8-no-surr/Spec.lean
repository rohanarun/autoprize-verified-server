namespace Autoprize

def PD1CodecTlvLengthExact2ValidScalar (cp : Nat) : Bool :=
  decide (cp ≤ 1114111 ∧ ¬ (55296 ≤ cp ∧ cp ≤ 57343))

def Statement : Prop :=
  ∀ cp : Nat, 55296 ≤ cp → cp ≤ 57343 → PD1CodecTlvLengthExact2ValidScalar cp = false

end Autoprize
