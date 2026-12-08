namespace Autoprize

/-- Bitset over m slots: true means bit is set. -/
abbrev Bits := Nat -> Bool

def setHash (m : Nat) (h : Nat -> Nat) (key : Nat) (b : Bits) : Bits :=
  fun i => if i = h key % m then true else b i

def insertOne (m : Nat) (hashes : List (Nat -> Nat)) (key : Nat) (b : Bits) : Bits :=
  hashes.foldl (fun acc h => setHash m h key acc) b

def insertAll (m : Nat) (hashes : List (Nat -> Nat)) (keys : List Nat) : Bits :=
  keys.foldl (fun acc k => insertOne m hashes k acc) (fun _ => false)

def mayContain (m : Nat) (hashes : List (Nat -> Nat)) (b : Bits) (key : Nat) : Bool :=
  hashes.all (fun h => b (h key % m))

/-- Zero False Negatives: every key inserted into the Bloom filter always tests positive. -/
def Statement : Prop :=
  ∀ (m : Nat) (hashes : List (Nat -> Nat)) (keys : List Nat) (k : Nat),
    m ≥ 1 ->
    k ∈ keys ->
    mayContain m hashes (insertAll m hashes keys) k = true

end Autoprize
