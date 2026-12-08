namespace Autoprize

def maxPlaintext : Nat := 16384
def maxCiphertext : Nat := 16640
def aeadTagSize : Nat := 16

def tlsCiphertextLen (ptLen padLen : Nat) : Nat :=
  ptLen + 1 + padLen + aeadTagSize

def acceptCiphertextLen (ctLen : Nat) : Bool :=
  aeadTagSize + 1 ≤ ctLen && ctLen ≤ maxCiphertext

def Statement : Prop :=
  ∀ ptLen padLen ctLen : Nat,
    (ptLen ≤ maxPlaintext → padLen ≤ 239 →
      tlsCiphertextLen ptLen padLen ≤ maxCiphertext ∧
      acceptCiphertextLen (tlsCiphertextLen ptLen padLen) = true) ∧
    (maxCiphertext < ctLen → acceptCiphertextLen ctLen = false)

end Autoprize