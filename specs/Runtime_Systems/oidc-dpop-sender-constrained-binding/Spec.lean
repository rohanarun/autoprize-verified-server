namespace Autoprize

structure DpopProof where
  jkt : Nat
  htm : Nat
  htu : Nat
  jti : Nat
  deriving DecidableEq, Repr

structure RsState where
  boundJkt : Nat
  usedJtis : List Nat
  acceptedProofs : List DpopProof
  deriving DecidableEq, Repr

def noDupJti : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupJti xs

inductive DpopStep : RsState → RsState → Prop where
  | acceptReq (s : RsState) (reqHtm reqHtu : Nat) (p : DpopProof)
      (hKey : p.jkt = s.boundJkt)
      (hM : p.htm = reqHtm)
      (hU : p.htu = reqHtu)
      (hFresh : p.jti ∉ s.usedJtis) :
      DpopStep s {
        s with
        usedJtis := p.jti :: s.usedJtis
        acceptedProofs := p :: s.acceptedProofs
      }

inductive DpopReach : RsState → RsState → Prop where
  | refl (s : RsState) : DpopReach s s
  | step {s1 s2 s3 : RsState} : DpopStep s1 s2 → DpopReach s2 s3 → DpopReach s1 s3

def Statement : Prop :=
  ∀ (jkt : Nat) (s : RsState),
    DpopReach { boundJkt := jkt, usedJtis := [], acceptedProofs := [] } s →
    noDupJti s.usedJtis ∧
    (∀ p : DpopProof, p ∈ s.acceptedProofs → p.jkt = jkt ∧ p.jti ∈ s.usedJtis)

end Autoprize