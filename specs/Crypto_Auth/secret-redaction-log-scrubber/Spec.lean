namespace Autoprize

def redactVal : Nat := 0

def scrubToken (secrets : List Nat) (tok : Nat) : Nat :=
  if tok ∈ secrets then redactVal else tok

def scrubLine (secrets : List Nat) (line : List Nat) : List Nat :=
  line.map (scrubToken secrets)

def Statement : Prop :=
  ∀ (secrets line : List Nat),
    redactVal ∉ secrets ->
    (∀ s ∈ secrets, s ∉ scrubLine secrets line) ∧
    (scrubLine secrets line).length = line.length

end Autoprize
