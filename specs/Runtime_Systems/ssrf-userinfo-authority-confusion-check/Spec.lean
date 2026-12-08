namespace Autoprize

structure UrlAuthority where
  userinfo : Option Nat
  host : Nat
  deriving DecidableEq, Repr

def validateAuthority (isAllowedHost : Nat → Bool) (auth : UrlAuthority) : Bool :=
  isAllowedHost auth.host

def Statement : Prop :=
  (∀ (isAllowed : Nat → Bool) (u1 u2 : Option Nat) (h : Nat),
    validateAuthority isAllowed { userinfo := u1, host := h } =
    validateAuthority isAllowed { userinfo := u2, host := h }) ∧
  (∀ (isAllowed : Nat → Bool) (spoofHost realHost : Nat),
    isAllowed realHost = false →
    validateAuthority isAllowed { userinfo := some spoofHost, host := realHost } = false)

end Autoprize