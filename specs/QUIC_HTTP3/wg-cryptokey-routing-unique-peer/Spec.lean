namespace Autoprize

structure WgPeer where
  peerId : Nat
  allowedIps : List Nat
  deriving DecidableEq, Repr

def peersDisjoint : List WgPeer → Prop
  | [] => True
  | p :: ps =>
    (∀ q : WgPeer, q ∈ ps → p.peerId ≠ q.peerId ∧ ∀ ip : Nat, ip ∈ p.allowedIps → ip ∉ q.allowedIps) ∧
    peersDisjoint ps

def routePeer (ip : Nat) : List WgPeer → Option Nat
  | [] => none
  | p :: ps => if ip ∈ p.allowedIps then some p.peerId else routePeer ip ps

def inboundAllowed (peerId innerSrc : Nat) (tbl : List WgPeer) : Prop :=
  routePeer innerSrc tbl = some peerId

def Statement : Prop :=
  ∀ (tbl : List WgPeer) (p : WgPeer) (ip : Nat),
    peersDisjoint tbl →
    p ∈ tbl →
    ip ∈ p.allowedIps →
    routePeer ip tbl = some p.peerId ∧
    (∀ otherId : Nat, otherId ≠ p.peerId → ¬ inboundAllowed otherId ip tbl)

end Autoprize