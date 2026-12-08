namespace Autoprize

def dropLeadingZeros : List UInt8 → List UInt8
  | [] => []
  | 0 :: xs => dropLeadingZeros xs
  | x :: xs => x :: xs

def unpadInner (raw : List UInt8) : Option (List UInt8 × UInt8) :=
  match dropLeadingZeros raw.reverse with
  | [] => none
  | ct :: revContent => some (revContent.reverse, ct)

def padInner (content : List UInt8) (ct : UInt8) (padLen : Nat) : List UInt8 :=
  content ++ [ct] ++ List.replicate padLen 0

def Statement : Prop :=
  ∀ (content : List UInt8) (ct : UInt8) (padLen : Nat),
    ct ≠ 0 →
    unpadInner (padInner content ct padLen) = some (content, ct)

end Autoprize