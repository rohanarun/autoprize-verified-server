namespace Autoprize

structure PQuic1rttAead0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PQuic1rttAead0Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    PQuic1rttAead0Nonce iv s1 = PQuic1rttAead0Nonce iv s2 → s1 = s2

end Autoprize
