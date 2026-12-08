namespace Autoprize

def xorAll : List UInt8 -> UInt8
  | [] => 0
  | b :: bs => b ^^^ xorAll bs

def removeAt : Nat -> List UInt8 -> List UInt8
  | _, [] => []
  | 0, _ :: bs => bs
  | i + 1, b :: bs => b :: removeAt i bs

def Statement : Prop :=
  ∀ (stripe : List UInt8) (i : Nat) (lost : UInt8),
    stripe[i]? = some lost ->
    xorAll stripe ^^^ xorAll (removeAt i stripe) = lost

end Autoprize
