namespace Autoprize

def maxTlsPlaintext : Nat := 16384

def splitChunksAux : Nat → Nat → List UInt8 → List (List UInt8)
  | 0, _, [] => []
  | 0, _, xs => [xs]
  | _ + 1, _, [] => []
  | fuel + 1, m, xs =>
    if xs.length ≤ m then [xs]
    else xs.take m :: splitChunksAux fuel m (xs.drop m)

def splitTlsRecords (xs : List UInt8) : List (List UInt8) :=
  splitChunksAux xs.length maxTlsPlaintext xs

def Statement : Prop :=
  ∀ xs : List UInt8,
    (splitTlsRecords xs).flatten = xs ∧
    (∀ frag ∈ splitTlsRecords xs, frag.length ≤ maxTlsPlaintext)

end Autoprize