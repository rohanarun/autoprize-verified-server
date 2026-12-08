namespace Autoprize

structure MeshHop where
  mtlsOk        : Bool
  allowedScopes : List Nat

def stepMesh (scopes : List Nat) (h : MeshHop) : List Nat :=
  if h.mtlsOk then scopes.filter (fun s => h.allowedScopes.contains s) else []

def runMesh (ingressScopes : List Nat) (hops : List MeshHop) : List Nat :=
  hops.foldl stepMesh ingressScopes

def Statement : Prop :=
  ∀ (ingressScopes : List Nat) (hops : List MeshHop),
    (∀ s, s ∈ runMesh ingressScopes hops -> s ∈ ingressScopes) ∧
    (∀ h, h ∈ hops -> h.mtlsOk = false -> runMesh ingressScopes hops = [])

end Autoprize
