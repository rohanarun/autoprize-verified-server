namespace Autoprize

def argon2MemPrime (m p : Nat) : Nat :=
  4 * p * (m / (4 * p))

def Statement : Prop :=
  ∀ m p : Nat,
    1 ≤ p →
    8 * p ≤ m →
    let m' := argon2MemPrime m p
    m' ≤ m ∧
    m' % (4 * p) = 0 ∧
    8 ≤ m' / p ∧
    2 ≤ (m' / p) / 4

end Autoprize