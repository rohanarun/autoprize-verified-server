namespace Autoprize

def serveRange (file : List UInt8) (startPos endPos : Nat) : Option (List UInt8) :=
  if startPos ≤ endPos ∧ endPos < file.length then
    some ((file.drop startPos).take (endPos - startPos + 1))
  else
    none

def Statement : Prop :=
  ∀ (file : List UInt8) (s e : Nat),
    (∀ out, serveRange file s e = some out ->
      s ≤ e ∧ e < file.length ∧ out.length = e - s + 1) ∧
    ((s > e ∨ e ≥ file.length) -> serveRange file s e = none)

end Autoprize
