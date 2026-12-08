namespace Autoprize

structure Token where
  scopes : List Nat
  exp    : Nat

def attenuate (parent : Token) (reqScopes : List Nat) (reqExp : Nat) : Token :=
  { scopes := parent.scopes.filter (fun s => reqScopes.contains s)
    exp := Nat.min parent.exp reqExp }

def attenuateChain (root : Token) (steps : List (List Nat × Nat)) : Token :=
  steps.foldl (fun t step => attenuate t step.1 step.2) root

def Statement : Prop :=
  ∀ (root : Token) (steps : List (List Nat × Nat)),
    let child := attenuateChain root steps
    child.exp ≤ root.exp ∧
    ∀ s, s ∈ child.scopes -> s ∈ root.scopes

end Autoprize
