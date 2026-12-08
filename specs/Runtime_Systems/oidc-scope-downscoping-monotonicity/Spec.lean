namespace Autoprize

def scopeSubset (sub sup : List Nat) : Prop :=
  ∀ s : Nat, s ∈ sub → s ∈ sup

inductive ScopeStep : List Nat → List Nat → Prop where
  | downscope (cur next : List Nat) (hSub : scopeSubset next cur) :
      ScopeStep cur next

inductive ScopeReach : List Nat → List Nat → Prop where
  | refl (s : List Nat) : ScopeReach s s
  | step {s1 s2 s3 : List Nat} : ScopeStep s1 s2 → ScopeReach s2 s3 → ScopeReach s1 s3

def Statement : Prop :=
  ∀ initScopes finalScopes : List Nat,
    ScopeReach initScopes finalScopes →
    scopeSubset finalScopes initScopes

end Autoprize