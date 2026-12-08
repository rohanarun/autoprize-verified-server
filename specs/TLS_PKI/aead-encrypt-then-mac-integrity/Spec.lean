namespace Autoprize

structure Cipher where
  enc : Nat -> Nat -> Nat -> Nat        -- key -> iv -> pt -> ct
  dec : Nat -> Nat -> Nat -> Nat        -- key -> iv -> ct -> pt
  mac : Nat -> Nat -> Nat -> Nat -> Nat -- mkey -> ad -> iv -> ct -> tag

def aeadSeal (C : Cipher) (ek mk ad iv pt : Nat) : Nat × Nat :=
  let ct := C.enc ek iv pt
  (ct, C.mac mk ad iv ct)

def aeadOpen (C : Cipher) (ek mk ad iv ct tag : Nat) : Option Nat :=
  if tag = C.mac mk ad iv ct then some (C.dec ek iv ct) else none

def Statement : Prop :=
  ∀ (C : Cipher) (ek mk : Nat),
    (∀ iv pt, C.dec ek iv (C.enc ek iv pt) = pt) ->
    (∀ a1 i1 c1 a2 i2 c2, C.mac mk a1 i1 c1 = C.mac mk a2 i2 c2 -> a1 = a2 ∧ i1 = i2 ∧ c1 = c2) ->
    (∀ ad iv pt, let sealed := aeadSeal C ek mk ad iv pt; aeadOpen C ek mk ad iv sealed.1 sealed.2 = some pt) ∧
    (∀ ad1 iv1 pt ad2 iv2 ct2,
      let sealed := aeadSeal C ek mk ad1 iv1 pt
      (ad2 ≠ ad1 ∨ iv2 ≠ iv1 ∨ ct2 ≠ sealed.1) ->
      aeadOpen C ek mk ad2 iv2 ct2 sealed.2 = none)

end Autoprize
