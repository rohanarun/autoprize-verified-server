namespace Autoprize

structure PDtls13EpochAead0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PDtls13EpochAead0Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    PDtls13EpochAead0Nonce iv s1 = PDtls13EpochAead0Nonce iv s2 → s1 = s2

end Autoprize
