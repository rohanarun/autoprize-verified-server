namespace Autoprize

def listPrefix : List String → List String → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && listPrefix xs ys

def cookieDomainMatch (hostOnly : Bool) (cookieRevDom reqRevDom : List String) : Bool :=
  if hostOnly then cookieRevDom == reqRevDom
  else listPrefix cookieRevDom reqRevDom

def cookiePathMatch (cookiePath reqPath : List String) : Bool :=
  listPrefix cookiePath reqPath

def Statement : Prop :=
  (∀ (d : List String), cookieDomainMatch false d d = true ∧ cookieDomainMatch true d d = true) ∧
  (∀ (sub : String), cookieDomainMatch false ["com", "example"] ["com", "example", sub] = true) ∧
  (cookieDomainMatch false ["com", "example"] ["com", "notexample"] = false) ∧
  (cookiePathMatch ["app"] ["app", "x"] = true ∧ cookiePathMatch ["app"] ["apple"] = false)

end Autoprize
