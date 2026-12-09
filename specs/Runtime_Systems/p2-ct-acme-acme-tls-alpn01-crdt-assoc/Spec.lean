namespace Autoprize

def PAcmeTlsAlpn017Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PAcmeTlsAlpn017Join (PAcmeTlsAlpn017Join a b) c = PAcmeTlsAlpn017Join a (PAcmeTlsAlpn017Join b c) ∧
    PAcmeTlsAlpn017Join a a = a

end Autoprize
