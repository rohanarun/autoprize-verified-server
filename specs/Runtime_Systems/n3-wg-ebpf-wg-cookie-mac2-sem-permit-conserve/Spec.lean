namespace Autoprize

structure PWgCookieMac26Sem where
  avail : Nat
  inUse : Nat

def PWgCookieMac26Acquire (s : PWgCookieMac26Sem) : PWgCookieMac26Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgCookieMac26Release (s : PWgCookieMac26Sem) : PWgCookieMac26Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgCookieMac26Sem,
    (PWgCookieMac26Acquire s).avail + (PWgCookieMac26Acquire s).inUse = s.avail + s.inUse ∧
    (PWgCookieMac26Release s).avail + (PWgCookieMac26Release s).inUse = s.avail + s.inUse

end Autoprize
