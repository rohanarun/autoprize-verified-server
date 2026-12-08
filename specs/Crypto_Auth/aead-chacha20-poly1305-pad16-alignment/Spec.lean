namespace Autoprize

def pad16 (n : Nat) : Nat :=
  (16 - n % 16) % 16

def macInputLen (aadLen ctLen : Nat) : Nat :=
  aadLen + pad16 aadLen + ctLen + pad16 ctLen + 16

def Statement : Prop :=
  ∀ aadLen ctLen : Nat,
    pad16 aadLen < 16 ∧
    (aadLen + pad16 aadLen) % 16 = 0 ∧
    macInputLen aadLen ctLen % 16 = 0 ∧
    aadLen + ctLen < macInputLen aadLen ctLen

end Autoprize