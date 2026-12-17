# rsrc1: `{$B+} {$T APPLIRON} {$R file}`

`src/Gaunt.pas` copies `src/Gauntlet.Rsrc.rsrc` (the original B&W resources without CODE) into
the application. `build.log` lists what came out: every input resource in its original order, then
CODE 0 and CODE 1 appended; `out/Gauntlet/CODE_*.bin` are those two. The copied resources
themselves were removed from the repository: they are the originals in `resources/d1_Gauntlet/`.
