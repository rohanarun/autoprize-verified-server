namespace Autoprize

def padToBlock (B : Nat) (k : List UInt8) : List UInt8 :=
  k ++ List.replicate (B - k.length) 0

def normalizeHmacKey (B : Nat) (hashFn : List UInt8 → List UInt8) (k : List UInt8) : List UInt8 :=
  if k.length > B then
    padToBlock B (hashFn k)
  else
    padToBlock B k

def Statement : Prop :=
  ∀ (B L : Nat) (hashFn : List UInt8 → List UInt8) (k : List UInt8),
    L ≤ B →
    (∀ m, (hashFn m).length = L) →
    (normalizeHmacKey B hashFn k).length = B

end Autoprize