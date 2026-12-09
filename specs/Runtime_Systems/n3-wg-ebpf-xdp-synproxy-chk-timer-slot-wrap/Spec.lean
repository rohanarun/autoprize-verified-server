namespace Autoprize

def PXdpSynproxyChk9Slot (now delay : Nat) : Nat := (now + delay) % 1500

def Statement : Prop :=
  ∀ now delay : Nat, PXdpSynproxyChk9Slot now delay < 1500

end Autoprize
