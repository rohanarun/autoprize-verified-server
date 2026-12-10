import Lake
open Lake DSL

package «autoprize-verified-server» where
  version := v!"0.2.0"

lean_lib VerifiedServerCore where
  srcDir := "."
  roots := #[`VerifiedServerCore]

@[default_target]
lean_exe «verified-server» where
  root := `Main
