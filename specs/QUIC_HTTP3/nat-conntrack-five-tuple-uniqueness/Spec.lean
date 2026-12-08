namespace Autoprize

structure NatEntry where
  srcIp : Nat
  srcPort : Nat
  extPort : Nat
  deriving DecidableEq, Repr

structure NatTable where
  minPort : Nat
  maxPort : Nat
  nextPort : Nat
  entries : List NatEntry
  deriving DecidableEq, Repr

def uniqueExtPorts : List NatEntry → Prop
  | [] => True
  | e :: es => (∀ e' : NatEntry, e' ∈ es → e'.extPort ≠ e.extPort) ∧ uniqueExtPorts es

inductive NatStep : NatTable → NatTable → Prop where
  | alloc (t : NatTable) (srcIp srcPort : Nat) (hRoom : t.nextPort ≤ t.maxPort) :
      NatStep t {
        t with
        nextPort := t.nextPort + 1
        entries := { srcIp := srcIp, srcPort := srcPort, extPort := t.nextPort } :: t.entries
      }

inductive NatReach : NatTable → NatTable → Prop where
  | refl (t : NatTable) : NatReach t t
  | step {t1 t2 t3 : NatTable} : NatStep t1 t2 → NatReach t2 t3 → NatReach t1 t3

def Statement : Prop :=
  ∀ (minP maxP : Nat) (t : NatTable),
    minP ≤ maxP →
    NatReach { minPort := minP, maxPort := maxP, nextPort := minP, entries := [] } t →
    uniqueExtPorts t.entries ∧
    t.nextPort ≤ maxP + 1 ∧
    (∀ e : NatEntry, e ∈ t.entries → minP ≤ e.extPort ∧ e.extPort < t.nextPort)

end Autoprize