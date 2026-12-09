namespace Autoprize

def PX509KeyusageCert6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509KeyusageCert6Attenuate p r ≤ p ∧ PX509KeyusageCert6Attenuate p r ≤ r

end Autoprize
