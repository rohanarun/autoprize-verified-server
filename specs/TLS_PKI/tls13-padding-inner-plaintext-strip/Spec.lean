namespace Autoprize

def padInner (payload : List Nat) (ct : Nat) (padLen : Nat) : List Nat :=
  payload ++ [ct] ++ List.replicate padLen 0

def dropLeadingZeros : List Nat -> List Nat
  | [] => []
  | 0 :: xs => dropLeadingZeros xs
  | x :: xs => x :: xs

def unpadInner (bs : List Nat) : Option (List Nat × Nat) :=
  match dropLeadingZeros bs.reverse with
  | [] => none
  | ct :: revPayload => some (revPayload.reverse, ct)

def Statement : Prop :=
  ∀ (payload : List Nat) (ct padLen : Nat),
    ct ≠ 0 ->
    unpadInner (padInner payload ct padLen) = some (payload, ct)

end Autoprize
