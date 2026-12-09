namespace Autoprize

structure PWgCookieMac16Sem where
  avail : Nat
  inUse : Nat

def PWgCookieMac16Acquire (s : PWgCookieMac16Sem) : PWgCookieMac16Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgCookieMac16Release (s : PWgCookieMac16Sem) : PWgCookieMac16Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgCookieMac16Sem,
    (PWgCookieMac16Acquire s).avail + (PWgCookieMac16Acquire s).inUse = s.avail + s.inUse ∧
    (PWgCookieMac16Release s).avail + (PWgCookieMac16Release s).inUse = s.avail + s.inUse

end Autoprize
