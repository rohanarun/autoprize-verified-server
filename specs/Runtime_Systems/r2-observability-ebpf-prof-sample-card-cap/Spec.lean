namespace Autoprize

structure PEbpfProfSample7Stats where
  accepted : Nat
  dropped : Nat

def PEbpfProfSample7Record (s : PEbpfProfSample7Stats) (ok : Bool) : PEbpfProfSample7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PEbpfProfSample7Stats, ∀ ok : Bool,
    (PEbpfProfSample7Record s ok).accepted + (PEbpfProfSample7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize
