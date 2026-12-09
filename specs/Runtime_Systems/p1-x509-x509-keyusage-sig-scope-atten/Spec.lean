namespace Autoprize

def PX509KeyusageSig6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509KeyusageSig6Attenuate p r ≤ p ∧ PX509KeyusageSig6Attenuate p r ≤ r

end Autoprize
