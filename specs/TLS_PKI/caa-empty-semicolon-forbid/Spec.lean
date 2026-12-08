namespace Autoprize

def caaIssueAllows (ca : Nat) (issuers : List (Option Nat)) : Bool :=
  issuers.any (fun x => x == some ca)

def Statement : Prop :=
  (∀ (ca : Nat) (n : Nat), caaIssueAllows ca (List.replicate n none) = false) ∧
  (∀ (target other : Nat) (n : Nat),
    caaIssueAllows target (some target :: List.replicate n none) = true ∧
    (other ≠ target → caaIssueAllows other (some target :: List.replicate n none) = false))

end Autoprize
