namespace Autoprize

inductive Framing where
  | chunked
  | fixed (n : Nat)
  | noBody
  deriving DecidableEq, Repr

def allEq (n : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => (x == n) && allEq n xs

def resolveFraming (hasTE : Bool) (cls : List Nat) : Option Framing :=
  if hasTE then
    if cls.isEmpty then some Framing.chunked else none
  else
    match cls with
    | [] => some Framing.noBody
    | n :: rest => if allEq n rest then some (Framing.fixed n) else none

def Statement : Prop :=
  (∀ (c : Nat) (cs : List Nat), resolveFraming true (c :: cs) = none) ∧
  (∀ (a b : Nat) (rest : List Nat), a ≠ b → resolveFraming false (a :: b :: rest) = none) ∧
  (∀ (n : Nat) (cls : List Nat),
    resolveFraming false cls = some (Framing.fixed n) → cls ≠ [] ∧ ∀ x, x ∈ cls → x = n)

end Autoprize
