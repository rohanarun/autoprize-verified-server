namespace Autoprize

structure PPiiRedactScrub7Stats where
  accepted : Nat
  dropped : Nat

def PPiiRedactScrub7Record (s : PPiiRedactScrub7Stats) (ok : Bool) : PPiiRedactScrub7Stats :=
  if ok then { s with accepted := s.accepted + 1 }
  else { s with dropped := s.dropped + 1 }

def Statement : Prop :=
  ∀ s : PPiiRedactScrub7Stats, ∀ ok : Bool,
    (PPiiRedactScrub7Record s ok).accepted + (PPiiRedactScrub7Record s ok).dropped = s.accepted + s.dropped + 1

end Autoprize
