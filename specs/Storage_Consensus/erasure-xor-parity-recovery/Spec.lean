namespace Autoprize

def xorAll : List (BitVec 64) → BitVec 64
  | [] => 0
  | b :: bs => b ^^^ xorAll bs

def Statement : Prop :=
  ∀ (left right : List (BitVec 64)) (erased : BitVec 64),
    let parity := xorAll (left ++ erased :: right)
    xorAll (left ++ right) ^^^ parity = erased

end Autoprize