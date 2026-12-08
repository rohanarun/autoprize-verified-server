namespace Autoprize

structure Cookie where
  isHostPrefixed : Bool
  secureAttr     : Bool
  hasDomainAttr  : Bool
  isRootPath     : Bool
  deriving DecidableEq

def acceptCookie (overTls : Bool) (c : Cookie) : Bool :=
  if c.isHostPrefixed then
    overTls && c.secureAttr && !c.hasDomainAttr && c.isRootPath
  else
    !c.secureAttr || overTls

def filterJar (overTls : Bool) (cs : List Cookie) : List Cookie :=
  cs.filter (acceptCookie overTls)

def Statement : Prop :=
  ∀ overTls cs c, c ∈ filterJar overTls cs ->
    (c.isHostPrefixed = true ->
      overTls = true ∧ c.secureAttr = true ∧ c.hasDomainAttr = false ∧ c.isRootPath = true) ∧
    (c.secureAttr = true -> overTls = true)

end Autoprize
