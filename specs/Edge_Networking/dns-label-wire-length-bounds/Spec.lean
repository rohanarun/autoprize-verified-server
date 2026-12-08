namespace Autoprize

def dnsWireLen (labels : List Nat) : Nat :=
  (labels.map (fun l => l + 1)).sum + 1

def validDnsName (labels : List Nat) : Bool :=
  labels.all (fun l => decide (0 < l ∧ l ≤ 63)) && decide (dnsWireLen labels ≤ 255)

def Statement : Prop :=
  ∀ labels, validDnsName labels = true ->
    dnsWireLen labels ≤ 255 ∧
    (∀ l ∈ labels, 0 < l ∧ l ≤ 63) ∧
    labels.length ≤ 127

end Autoprize
