namespace Autoprize

structure PTls13RecordAead0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PTls13RecordAead0Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    PTls13RecordAead0Nonce iv s1 = PTls13RecordAead0Nonce iv s2 → s1 = s2

end Autoprize
