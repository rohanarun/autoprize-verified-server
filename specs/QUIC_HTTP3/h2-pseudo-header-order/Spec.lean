namespace Autoprize

def validPseudoAux : Bool → List Bool → Bool
  | _, [] => true
  | false, true :: rest => validPseudoAux false rest
  | false, false :: rest => validPseudoAux true rest
  | true, true :: _ => false
  | true, false :: rest => validPseudoAux true rest

def validPseudoOrder (hs : List Bool) : Bool :=
  validPseudoAux false hs

def Statement : Prop :=
  ∀ (hs : List Bool),
    validPseudoOrder hs = true ↔
      ∃ m n : Nat, hs = List.replicate m true ++ List.replicate n false

end Autoprize
