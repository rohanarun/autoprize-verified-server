namespace Autoprize

structure CompressedCert where
  algId : Nat
  declaredLen : Nat
  payload : List UInt8

def acceptCompressedCert (offeredAlgs : List Nat) (maxCertSize : Nat)
    (decompress : Nat → List UInt8 → Option (List UInt8))
    (cc : CompressedCert) : Option (List UInt8) :=
  if offeredAlgs.contains cc.algId && cc.declaredLen ≤ maxCertSize then
    match decompress cc.algId cc.payload with
    | some raw => if raw.length == cc.declaredLen then some raw else none
    | none => none
  else
    none

def Statement : Prop :=
  ∀ (offered : List Nat) (maxSize : Nat)
    (decomp : Nat → List UInt8 → Option (List UInt8))
    (cc : CompressedCert) (raw : List UInt8),
    acceptCompressedCert offered maxSize decomp cc = some raw →
    cc.algId ∈ offered ∧ raw.length ≤ maxSize ∧ raw.length = cc.declaredLen

end Autoprize