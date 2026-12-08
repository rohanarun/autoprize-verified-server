namespace Autoprize

def sumBits : List Bool → Nat
  | [] => 0
  | true :: xs => 1 + sumBits xs
  | false :: xs => sumBits xs

def cbdSample (a b : List Bool) : Int :=
  Int.ofNat (sumBits a) - Int.ofNat (sumBits b)

def Statement : Prop :=
  ∀ (eta : Nat) (a b : List Bool),
    a.length = eta →
    b.length = eta →
    -(Int.ofNat eta) ≤ cbdSample a b ∧
    cbdSample a b ≤ Int.ofNat eta

end Autoprize