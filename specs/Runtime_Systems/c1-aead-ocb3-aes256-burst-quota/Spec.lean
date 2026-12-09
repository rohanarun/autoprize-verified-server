namespace Autoprize

def POcb3Aes2567CanEncrypt (used chunk cap : Nat) : Bool :=
  decide (used + chunk ≤ cap)

def POcb3Aes2567Apply (used chunk cap : Nat) : Nat :=
  if POcb3Aes2567CanEncrypt used chunk cap then used + chunk else used

def Statement : Prop :=
  ∀ used chunk cap : Nat, used ≤ cap →
    POcb3Aes2567Apply used chunk cap ≤ cap ∧ used ≤ POcb3Aes2567Apply used chunk cap

end Autoprize
