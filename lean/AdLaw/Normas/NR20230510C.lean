import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de maig del 2023, que desplega els articles 46, 47 i 51 de la Llei 42/2022, de l’1 de desembre, de l’economia digital, l’emprenedoria i innovació, els quals modifiquen els articles 38 <em>bis</em>.2.<em>a</em>, 38 <em>ter</em>.2.<em>B.d</em>, 101 <em>quinquies.a</em> i 101.<em>septies.a</em> de la Llei 9/2012, del 31 de maig, de modificació de la Llei qualificada d’immigració (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230510C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 10 de maig del 2023, que desplega els articles 46, 47 i 51 de la Llei 42/2022, de l’1 de desembre, de l’economia digital, l’emprenedoria i innovació, els quals modifiquen els articles 38 <em>bis</em>.2.<em>a</em>, 38 <em>ter</em>.2.<em>B.d</em>, 101 <em>quinquies.a</em> i 101.<em>septies.a</em> de la Llei 9/2012, del 31 de maig, de modificació de la Llei qualificada d’immigració

0 remisiones internas, 0 no resuelven. -/
theorem «R20230510C».remisiones : bienFormada «R20230510C» = true ∧ fallos «R20230510C» = [] := by
  decide +kernel

end AdLaw.Normas
