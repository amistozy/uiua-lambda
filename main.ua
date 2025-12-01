|Var {Name}
|Abs {Name Body}
|App {Func Arg}

FreeVars ← |1 ⍣(
  □ °Var
| ▽¬⊸⌕ ⊓□FreeVars °Abs
| ◴⊂∩FreeVars °App
)
FreshName ← ⍣(◇˜⊂@′ /↥ ▽⊸≡◇(⧻regex $"^_′*$"))∘
Subst ← |3 ⍣(
  ⨬(Var|⋅∘) ⤚≍ °Var
| ⍜(°App|∩⌟₂Subst)
| ⍜(°Abs|⍣(
      ⊃(⊙∘|˙⍤≍⊙⋅⊙◌)
    | ⊃(⊙Subst|˙⍤¬˜∊□⊙⋅⋅FreeVars)
    | ◡(FreshName⊙(⊂∩FreeVars⊙⋅∘))
      ⟜(Subst Subst⊃(⋅⋅∘|˜⊙Var))
    )
  )
)
Step ← |1 ⍣(
  ⍜Abs~Body(Step)
| Subst ˜⊙∘ °(App Abs)
| ⍜(°App|∩Step)
| ∘
)
Eval ← ⍥Step∞

# str ? expr
Show ← |1 ⍣(
  °Var
| $"(λ_⋅_)" ⊙Show °Abs
| $"(_ _)" ∩Show °App
)

TraceEval ← &p "Done." ◌⍥(Step ⊸(&p Show))∞

Id    ← Abs "x" Var "x"
Const ← Abs "x" Abs "y" Var "x"
Zero  ← Abs "f" Abs "x" Var "x"
Suc   ← Abs "n" Abs "f" Abs "x" App Var "f" App App Var "n" Var "f" Var "x"

TraceEval App App Const Id Var "a"
TraceEval App Abs "x" Abs "y" Var "x" Var "y"
TraceEval App Suc Zero
