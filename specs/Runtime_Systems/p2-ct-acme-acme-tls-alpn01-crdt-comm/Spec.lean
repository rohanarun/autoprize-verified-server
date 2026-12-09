namespace Autoprize

def PAcmeTlsAlpn016Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PAcmeTlsAlpn016Join a b = PAcmeTlsAlpn016Join b a

end Autoprize
