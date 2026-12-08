namespace Autoprize

structure Cert where
  subject   : Nat
  issuer    : Nat
  notBefore : Nat
  notAfter  : Nat
  isCA      : Bool
  deriving DecidableEq

def timeValid (now : Nat) (c : Cert) : Bool :=
  decide (c.notBefore ≤ now ∧ now ≤ c.notAfter)

/-- Verify a chain ordered from leaf up to (and ending right below) a trusted root subject. -/
def verifyChain (now rootSubject : Nat) : List Cert -> Bool
  | [] => false
  | [leaf] => timeValid now leaf && decide (leaf.issuer = rootSubject)
  | c :: parent :: rest =>
      timeValid now c &&
      decide (c.issuer = parent.subject) &&
      parent.isCA &&
      verifyChain now rootSubject (parent :: rest)

def Statement : Prop :=
  ∀ (now rootSubj : Nat) (chain : List Cert),
    verifyChain now rootSubj chain = true ->
    (∀ c ∈ chain, c.notBefore ≤ now ∧ now ≤ c.notAfter) ∧
    (∀ c ∈ chain.tail, c.isCA = true)

end Autoprize
