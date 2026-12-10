namespace Autoprize

def PD1CodecUtf8Surrogate2ValidScalar (cp : Nat) : Bool :=
  decide (cp ≤ 1114111 ∧ ¬ (55296 ≤ cp ∧ cp ≤ 57343))

def Statement : Prop :=
  ∀ cp : Nat, 55296 ≤ cp → cp ≤ 57343 → PD1CodecUtf8Surrogate2ValidScalar cp = false

end Autoprize
