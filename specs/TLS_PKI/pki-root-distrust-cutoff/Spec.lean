namespace Autoprize

structure LeafCert where
  notBefore : Nat
  notAfter : Nat
  deriving DecidableEq, Repr

def rootAccepts (distrustAfter : Option Nat) (now : Nat) (leaf : LeafCert) : Bool :=
  let timeOk := decide (leaf.notBefore <= now) && decide (now <= leaf.notAfter)
  let cutoffOk :=
    match distrustAfter with
    | none => true
    | some d => decide (leaf.notBefore < d)
  timeOk && cutoffOk

def Statement : Prop :=
  (∀ (d1 d2 now : Nat) (leaf : LeafCert),
    d1 <= d2 → rootAccepts (some d1) now leaf = true → rootAccepts (some d2) now leaf = true) ∧
  (∀ (d now : Nat) (leaf : LeafCert),
    rootAccepts (some d) now leaf = true → rootAccepts none now leaf = true) ∧
  (∀ (d now : Nat) (leaf : LeafCert),
    d <= leaf.notBefore → rootAccepts (some d) now leaf = false)

end Autoprize
