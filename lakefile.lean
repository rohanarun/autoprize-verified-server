import Lake
open Lake DSL

package «autoprize-verified-server» where
  version := v!"0.3.0"

target tcpShimO pkg : System.FilePath := do
  let oFile := pkg.buildDir / "c" / "tcp_shim.o"
  let srcJob ← inputTextFile <| pkg.dir / "native" / "tcp_shim.c"
  let weakArgs := #["-I", (← getLeanIncludeDir).toString]
  buildO oFile srcJob weakArgs #["-fPIC", "-O2"] "cc" getLeanTrace

extern_lib libtcpshim pkg := do
  let name := nameToStaticLib "tcpshim"
  let oJob ← tcpShimO.fetch
  buildStaticLib (pkg.staticLibDir / name) #[oJob]

lean_lib CommunityProofs where
  srcDir := "."
  globs := #[.submodules `CommunityProofs]

lean_lib VerifiedServerCore where
  srcDir := "."
  roots := #[`VerifiedServerCore]

lean_lib Server where
  srcDir := "."
  globs := #[.submodules `Server]

@[default_target]
lean_exe «verified-server» where
  root := `Main
