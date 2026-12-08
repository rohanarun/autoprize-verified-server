namespace Autoprize

inductive LogNode where
  | leaf (val : Nat)
  | obj (entries : List (Nat × LogNode))

mutual
  def scrubNode (sensitive : List Nat) (redactedVal : Nat) : LogNode -> LogNode
    | .leaf v => .leaf v
    | .obj entries => .obj (scrubEntries sensitive redactedVal entries)

  def scrubEntries (sensitive : List Nat) (redactedVal : Nat) :
      List (Nat × LogNode) -> List (Nat × LogNode)
    | [] => []
    | (k, v) :: rest =>
        let v' := if sensitive.contains k then .leaf redactedVal
                  else scrubNode sensitive redactedVal v
        (k, v') :: scrubEntries sensitive redactedVal rest
end

mutual
  def cleanNode (sensitive : List Nat) (redactedVal : Nat) : LogNode -> Prop
    | .leaf _ => True
    | .obj entries => cleanEntries sensitive redactedVal entries

  def cleanEntries (sensitive : List Nat) (redactedVal : Nat) :
      List (Nat × LogNode) -> Prop
    | [] => True
    | (k, v) :: rest =>
        (if sensitive.contains k then v = .leaf redactedVal
         else cleanNode sensitive redactedVal v) ∧
        cleanEntries sensitive redactedVal rest
end

def Statement : Prop :=
  ∀ (sensitive : List Nat) (redactedVal : Nat) (node : LogNode),
    cleanNode sensitive redactedVal (scrubNode sensitive redactedVal node)

end Autoprize
