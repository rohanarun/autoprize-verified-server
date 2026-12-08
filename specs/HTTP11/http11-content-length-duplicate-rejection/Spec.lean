namespace Autoprize

def resolveContentLength : List Nat -> Option Nat
  | [] => none
  | x :: xs => if xs.all (fun y => y == x) then some x else none

def Statement : Prop :=
  (∀ cls n, resolveContentLength cls = some n -> cls ≠ [] ∧ ∀ x ∈ cls, x = n) ∧
  (∀ cls n, cls ≠ [] -> (∀ x ∈ cls, x = n) -> resolveContentLength cls = some n) ∧
  (∀ cls a b, a ∈ cls -> b ∈ cls -> a ≠ b -> resolveContentLength cls = none)

end Autoprize
