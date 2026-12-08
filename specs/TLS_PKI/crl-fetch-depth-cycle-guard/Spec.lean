namespace Autoprize

def verifyCRLSigner (crlSignerOf : Nat → Option Nat) (isTrustAnchor : Nat → Bool) :
    Nat → List Nat → Nat → Bool
  | 0, _, s => isTrustAnchor s
  | fuel + 1, visited, s =>
    if isTrustAnchor s then true
    else if visited.contains s then false
    else
      match crlSignerOf s with
      | none => false
      | some parent => verifyCRLSigner crlSignerOf isTrustAnchor fuel (s :: visited) parent

def Statement : Prop :=
  (∀ (f : Nat → Option Nat) (ta : Nat → Bool) (fuel s : Nat) (vis : List Nat),
    ta s = false → vis.contains s = true → verifyCRLSigner f ta (fuel + 1) vis s = false) ∧
  (∀ (f : Nat → Option Nat) (ta : Nat → Bool) (fuel s : Nat) (vis : List Nat),
    ta s = false → f s = some s → verifyCRLSigner f ta (fuel + 2) vis s = false)

end Autoprize
