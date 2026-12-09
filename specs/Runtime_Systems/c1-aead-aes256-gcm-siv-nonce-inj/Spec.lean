namespace Autoprize

structure PAes256GcmSiv0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PAes256GcmSiv0Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    PAes256GcmSiv0Nonce iv s1 = PAes256GcmSiv0Nonce iv s2 → s1 = s2

end Autoprize
