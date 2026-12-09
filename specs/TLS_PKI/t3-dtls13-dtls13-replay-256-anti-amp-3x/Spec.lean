namespace Autoprize

def PDtls13Replay2566CanSend (sent pkt recv : Nat) : Bool :=
  decide (sent + pkt ≤ 3 * recv)

def Statement : Prop :=
  ∀ sent pkt recv : Nat, PDtls13Replay2566CanSend sent pkt recv = true →
    sent + pkt ≤ 3 * recv ∧ pkt ≤ 3 * recv

end Autoprize
