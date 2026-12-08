namespace Autoprize

structure DnsQuery where
  txId  : Nat
  qname : Nat
  qtype : Nat
  deriving DecidableEq

structure ResolverState where
  nextTx  : Nat
  pending : List DnsQuery
  cached  : List DnsQuery
  deriving DecidableEq

inductive Step : ResolverState -> ResolverState -> Prop where
  | sendQuery (s : ResolverState) (qn qt : Nat) :
      Step s {
        nextTx := s.nextTx + 1
        pending := { txId := s.nextTx, qname := qn, qtype := qt } :: s.pending
        cached := s.cached }
  | recvResp (s : ResolverState) (q : DnsQuery) :
      q ∈ s.pending ->
      Step s {
        nextTx := s.nextTx
        pending := s.pending.erase q
        cached := q :: s.cached }

inductive Reachable : ResolverState -> Prop where
  | base : Reachable { nextTx := 0, pending := [], cached := [] }
  | step {s s' : ResolverState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ q ∈ s.pending, q.txId < s.nextTx) ∧
    (∀ q ∈ s.cached, q.txId < s.nextTx) ∧
    (s.pending.map DnsQuery.txId).Nodup ∧
    (s.cached.map DnsQuery.txId).Nodup ∧
    (∀ q1 ∈ s.pending, ∀ q2 ∈ s.cached, q1.txId ≠ q2.txId)

end Autoprize
