namespace Autoprize

structure IndirectEntry where
  serial : Nat
  issuerOverride : Option Nat
  deriving DecidableEq, Repr

def resolveIndirect (curIssuer : Nat) : List IndirectEntry → List (Nat × Nat)
  | [] => []
  | e :: rest =>
    let eff := e.issuerOverride.getD curIssuer
    (eff, e.serial) :: resolveIndirect eff rest

def finalIssuer (curIssuer : Nat) : List IndirectEntry → Nat
  | [] => curIssuer
  | e :: rest => finalIssuer (e.issuerOverride.getD curIssuer) rest

def Statement : Prop :=
  (∀ (iss : Nat) (es : List IndirectEntry),
    (resolveIndirect iss es).length = es.length) ∧
  (∀ (iss ser : Nat) (es : List IndirectEntry),
    resolveIndirect iss (es ++ [{ serial := ser, issuerOverride := none }]) =
      resolveIndirect iss es ++ [(finalIssuer iss es, ser)])

end Autoprize
