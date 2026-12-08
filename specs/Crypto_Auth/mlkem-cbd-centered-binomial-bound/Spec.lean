namespace Autoprize

def bitSum : Nat -> (Nat -> Bool) -> Nat
  | 0, _ => 0
  | k + 1, f => (if f k then 1 else 0) + bitSum k f

/-- Centered Binomial Distribution sample: sum_{j=0}^{eta-1} a(j) - sum_{j=0}^{eta-1} b(j). -/
def cbdSample (eta : Nat) (bits : Nat -> Bool) : Int :=
  (bitSum eta (fun j => bits (2 * j)) : Int) - (bitSum eta (fun j => bits (2 * j + 1)) : Int)

/-- FIPS 203 §4.2.2 CBD_eta Noise Bound: for all eta and arbitrary bitstreams, -eta <= cbdSample <= eta. -/
def Statement : Prop :=
  ∀ (eta : Nat) (bits : Nat -> Bool),
    -(eta : Int) ≤ cbdSample eta bits ∧ cbdSample eta bits ≤ (eta : Int)

end Autoprize
