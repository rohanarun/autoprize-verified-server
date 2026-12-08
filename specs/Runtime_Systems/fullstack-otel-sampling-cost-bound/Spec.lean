namespace Autoprize

structure SpanRec where
  spanId  : Nat
  sampled : Bool

def stepExport (maxExports : Nat) (acc : List SpanRec) (sp : SpanRec) : List SpanRec :=
  if sp.sampled && acc.length < maxExports then sp :: acc else acc

def runExport (maxExports : Nat) (spans : List SpanRec) : List SpanRec :=
  spans.foldl (stepExport maxExports) []

def Statement : Prop :=
  ∀ (maxExports : Nat) (spans : List SpanRec),
    let out := runExport maxExports spans
    out.length ≤ maxExports ∧
    ∀ sp, sp ∈ out -> sp.sampled = true

end Autoprize
