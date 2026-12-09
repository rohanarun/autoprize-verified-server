namespace Autoprize

def PCtOperatorDiversity8HlcRecv (localPhys localLog remotePhys remoteLog : Nat) : Nat × Nat :=
  let p := max localPhys remotePhys
  (p, max localLog remoteLog + 1)

def Statement : Prop :=
  ∀ lp ll rp rl : Nat,
    let res := PCtOperatorDiversity8HlcRecv lp ll rp rl
    lp ≤ res.1 ∧ rp ≤ res.1 ∧ ll < res.2 ∧ rl < res.2

end Autoprize
