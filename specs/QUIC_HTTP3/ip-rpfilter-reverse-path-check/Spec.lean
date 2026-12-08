namespace Autoprize

def rpfAccept (fibLookup : Nat → Option Nat) (srcIp inIface : Nat) : Bool :=
  match fibLookup srcIp with
  | some outIface => decide (outIface = inIface)
  | none => false

def Statement : Prop :=
  ∀ (fibLookup : Nat → Option Nat) (srcIp inIface : Nat),
    (rpfAccept fibLookup srcIp inIface = true ↔ fibLookup srcIp = some inIface) ∧
    (∀ otherIface : Nat, fibLookup srcIp = some otherIface → otherIface ≠ inIface →
      rpfAccept fibLookup srcIp inIface = false) ∧
    (fibLookup srcIp = none → rpfAccept fibLookup srcIp inIface = false)

end Autoprize