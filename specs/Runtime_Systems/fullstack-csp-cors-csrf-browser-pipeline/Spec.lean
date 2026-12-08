namespace Autoprize

structure BrowserReq where
  origin     : Nat
  headerCsrf : Nat
  cookieCsrf : Nat
  sameSiteOk : Bool

def allowBrowserMutation (allowedOrigins : List Nat) (r : BrowserReq) : Bool :=
  allowedOrigins.contains r.origin &&
  decide (r.headerCsrf = r.cookieCsrf) &&
  r.sameSiteOk

def Statement : Prop :=
  ∀ (allowedOrigins : List Nat) (r : BrowserReq),
    allowBrowserMutation allowedOrigins r = true ->
    r.origin ∈ allowedOrigins ∧ r.headerCsrf = r.cookieCsrf ∧ r.sameSiteOk = true

end Autoprize
