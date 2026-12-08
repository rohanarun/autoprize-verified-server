namespace Autoprize

def selectSigAlg (serverAlgs clientAlgs certAlgs : List Nat) : Option Nat :=
  serverAlgs.find? (fun a => clientAlgs.contains a && certAlgs.contains a)

def Statement : Prop :=
  ∀ (sAlgs cAlgs kAlgs : List Nat),
    (∀ a, selectSigAlg sAlgs cAlgs kAlgs = some a → a ∈ sAlgs ∧ a ∈ cAlgs ∧ a ∈ kAlgs) ∧
    (selectSigAlg sAlgs cAlgs kAlgs = none ↔ ∀ a, ¬ (a ∈ sAlgs ∧ a ∈ cAlgs ∧ a ∈ kAlgs))

end Autoprize