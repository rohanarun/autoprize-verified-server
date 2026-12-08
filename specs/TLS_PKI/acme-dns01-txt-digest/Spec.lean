namespace Autoprize

inductive ChallengeKind where
  | http01
  | dns01
  | tlsAlpn01
  deriving DecidableEq, Repr

def challengePermitted (isWildcard : Bool) (kind : ChallengeKind) : Bool :=
  if isWildcard then kind == ChallengeKind.dns01 else true

def dns01Matches (expectedDigest : Nat) (txtRecords : List Nat) : Bool :=
  txtRecords.contains expectedDigest

def Statement : Prop :=
  (challengePermitted true ChallengeKind.http01 = false) ∧
  (challengePermitted true ChallengeKind.tlsAlpn01 = false) ∧
  (challengePermitted true ChallengeKind.dns01 = true) ∧
  (∀ (d : Nat) (r1 r2 : List Nat),
    dns01Matches d r1 = true → dns01Matches d (r1 ++ r2) = true ∧ dns01Matches d (r2 ++ r1) = true)

end Autoprize
