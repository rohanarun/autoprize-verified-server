namespace Autoprize

def chooseRenewalTime (winStart winEnd jitter : Nat) : Nat :=
  Nat.min (winStart + jitter) winEnd

def shouldRenewNow (now winStart winEnd jitter : Nat) : Bool :=
  decide (chooseRenewalTime winStart winEnd jitter <= now)

def Statement : Prop :=
  (∀ (s e j : Nat),
    s <= e → s <= chooseRenewalTime s e j ∧ chooseRenewalTime s e j <= e) ∧
  (∀ (now s e j : Nat),
    s <= e → e <= now → shouldRenewNow now s e j = true)

end Autoprize
