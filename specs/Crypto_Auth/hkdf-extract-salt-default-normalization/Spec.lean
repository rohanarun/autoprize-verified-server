namespace Autoprize

def normalizeSalt (hashLen : Nat) (salt : List UInt8) : List UInt8 :=
  if salt.isEmpty then List.replicate hashLen 0 else salt

def Statement : Prop :=
  ∀ (hashLen : Nat) (salt : List UInt8),
    0 < hashLen →
    (normalizeSalt hashLen []).length = hashLen ∧
    normalizeSalt hashLen (normalizeSalt hashLen salt) = normalizeSalt hashLen salt ∧
    (normalizeSalt hashLen salt).length > 0

end Autoprize