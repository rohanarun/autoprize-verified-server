namespace Autoprize

def resolveBundle (localTD localBundle : Nat) (fed : List (Nat × Nat)) (peerTD : Nat) : Option Nat :=
  if peerTD == localTD then some localBundle
  else
    match fed.find? (fun p => p.1 == peerTD) with
    | none => none
    | some p => some p.2

def Statement : Prop :=
  (∀ (ltd lb : Nat) (fed : List (Nat × Nat)),
    resolveBundle ltd lb fed ltd = some lb) ∧
  (∀ (ltd lb peer : Nat) (fed : List (Nat × Nat)),
    peer ≠ ltd → (∀ p, p ∈ fed → p.1 ≠ peer) → resolveBundle ltd lb fed peer = none) ∧
  (∀ (ltd lb d b : Nat) (fed : List (Nat × Nat)),
    resolveBundle ltd lb ((d, b) :: fed) ltd = some lb)

end Autoprize
