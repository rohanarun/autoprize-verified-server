namespace Autoprize

def PAcmeHttp01Token5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PAcmeHttp01Token5Commit y t = false

end Autoprize
