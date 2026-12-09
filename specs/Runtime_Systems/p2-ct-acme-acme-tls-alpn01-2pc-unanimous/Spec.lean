namespace Autoprize

def PAcmeTlsAlpn015Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PAcmeTlsAlpn015Commit y t = false

end Autoprize
