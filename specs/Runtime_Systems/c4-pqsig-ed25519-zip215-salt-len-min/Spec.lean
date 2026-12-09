namespace Autoprize

def PEd25519Zip2159CheckSalt (saltLen : Nat) : Bool := decide (32 ≤ saltLen)

def Statement : Prop :=
  ∀ s1 s2 : Nat, PEd25519Zip2159CheckSalt s1 = true → s1 ≤ s2 → PEd25519Zip2159CheckSalt s2 = true

end Autoprize
