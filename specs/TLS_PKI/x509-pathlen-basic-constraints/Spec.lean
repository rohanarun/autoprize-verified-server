namespace Autoprize

structure Cert where
  isCA    : Bool
  pathLen : Option Nat
  deriving DecidableEq

/-- Validate chain ordered from leaf to root: leaf :: intermediates_and_root.
    `below` counts how many intermediate CA certs already sit below the current CA. -/
def validIssuers : Nat -> List Cert -> Bool
  | _, [] => true
  | below, c :: rest =>
      c.isCA &&
      (match c.pathLen with
       | none => true
       | some lim => below ≤ lim) &&
      validIssuers (below + 1) rest

def validChain : List Cert -> Bool
  | [] => false
  | _leaf :: issuers => !issuers.isEmpty && validIssuers 0 issuers

def Statement : Prop :=
  ∀ leaf issuers, validChain (leaf :: issuers) = true ->
    issuers ≠ [] ∧
    (∀ c ∈ issuers, c.isCA = true) ∧
    (∀ i (hi : i < issuers.length) lim,
      (issuers[i]'hi).pathLen = some lim -> i ≤ lim)

end Autoprize
