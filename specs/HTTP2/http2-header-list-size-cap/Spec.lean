namespace Autoprize

def fieldBytes (f : Nat × Nat) : Nat := f.1 + f.2 + 32

def headerListBytes (hs : List (Nat × Nat)) : Nat :=
  (hs.map fieldBytes).sum

def decodeBoundedAux (maxSize acc : Nat) : List (Nat × Nat) -> Option Nat
  | [] => if acc ≤ maxSize then some acc else none
  | f :: rest =>
      let next := acc + fieldBytes f
      if next ≤ maxSize then decodeBoundedAux maxSize next rest else none

def decodeHeadersBounded (maxSize : Nat) (hs : List (Nat × Nat)) : Option Nat :=
  decodeBoundedAux maxSize 0 hs

def Statement : Prop :=
  ∀ maxSize hs,
    (decodeHeadersBounded maxSize hs = some (headerListBytes hs) ↔ headerListBytes hs ≤ maxSize) ∧
    (decodeHeadersBounded maxSize hs = none ↔ maxSize < headerListBytes hs)

end Autoprize
