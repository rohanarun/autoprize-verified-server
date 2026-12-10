-- Auto-wired verbatim from specs/Edge_Networking/proxy-http-smuggling-cl-te-rejection/Spec.lean (sha256:0d9bc7622528a1b9)
namespace Community.HttpSmuggling

namespace Autoprize

inductive Framing where
  | noBody
  | chunked
  | fixedLen (n : Nat)
  deriving DecidableEq, Repr

def allEqual (v : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => (x == v) && allEqual v xs

def parseFraming (hasTe : Bool) (clVals : List Nat) : Option Framing :=
  match hasTe, clVals with
  | true, [] => some .chunked
  | true, _ :: _ => none
  | false, [] => some .noBody
  | false, v :: vs => if allEqual v vs then some (.fixedLen v) else none

def Statement : Prop :=
  (∀ (v : Nat) (vs : List Nat), parseFraming true (v :: vs) = none) ∧
  (∀ (v1 v2 : Nat) (rest : List Nat), v1 ≠ v2 → parseFraming false (v1 :: v2 :: rest) = none) ∧
  (∀ (hasTe : Bool) (clVals : List Nat) (n : Nat),
    parseFraming hasTe clVals = some (.fixedLen n) →
    hasTe = false ∧ ∀ x : Nat, x ∈ clVals → x = n)

end Autoprize

end Community.HttpSmuggling
