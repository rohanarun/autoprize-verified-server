namespace Autoprize

def PTcpWscaleShift6CanSend (sent pkt recv : Nat) : Bool :=
  decide (sent + pkt ≤ 3 * recv)

def Statement : Prop :=
  ∀ sent pkt recv : Nat, PTcpWscaleShift6CanSend sent pkt recv = true →
    sent + pkt ≤ 3 * recv ∧ pkt ≤ 3 * recv

end Autoprize
