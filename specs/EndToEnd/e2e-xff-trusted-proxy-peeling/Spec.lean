namespace Autoprize

def peelTrustedRev (isTrusted : Nat -> Bool) : List Nat -> Option Nat
  | [] => none
  | ip :: rest => if isTrusted ip then peelTrustedRev isTrusted rest else some ip

def extractClientIp (isTrusted : Nat -> Bool) (xff : List Nat) : Option Nat :=
  peelTrustedRev isTrusted xff.reverse

def Statement : Prop :=
  ∀ (isTrusted : Nat -> Bool) (spoofed proxies : List Nat) (realClient : Nat),
    isTrusted realClient = false ->
    (∀ p ∈ proxies, isTrusted p = true) ->
    extractClientIp isTrusted (spoofed ++ realClient :: proxies) = some realClient

end Autoprize
