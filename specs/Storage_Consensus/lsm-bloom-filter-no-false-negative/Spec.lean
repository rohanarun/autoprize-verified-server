namespace Autoprize

def BitSet := Nat → Bool

def setPositions (positions : List Nat) (bs : BitSet) : BitSet :=
  fun i => if positions.contains i then true else bs i

def insertKey (hashes : List (Nat → Nat)) (k : Nat) (bs : BitSet) : BitSet :=
  setPositions (hashes.map (fun h => h k)) bs

def buildBloom (hashes : List (Nat → Nat)) (keys : List Nat) (init : BitSet) : BitSet :=
  keys.foldl (fun bs k => insertKey hashes k bs) init

def mayContain (hashes : List (Nat → Nat)) (bs : BitSet) (k : Nat) : Bool :=
  (hashes.map (fun h => h k)).all bs

def Statement : Prop :=
  ∀ (hashes : List (Nat → Nat)) (keys : List Nat) (init : BitSet) (k : Nat),
    k ∈ keys →
    mayContain hashes (buildBloom hashes keys init) k = true

end Autoprize