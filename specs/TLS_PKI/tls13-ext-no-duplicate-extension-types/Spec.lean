namespace Autoprize

structure TlsExt where
  extType : Nat
  payload : List UInt8

def noDupNat : List Nat → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && noDupNat xs

def noDupNatProp : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupNatProp xs

def hasNoDupExtTypes (exts : List TlsExt) : Bool :=
  noDupNat (exts.map (fun e => e.extType))

def Statement : Prop :=
  ∀ exts : List TlsExt,
    hasNoDupExtTypes exts = true ↔ noDupNatProp (exts.map (fun e => e.extType))

end Autoprize