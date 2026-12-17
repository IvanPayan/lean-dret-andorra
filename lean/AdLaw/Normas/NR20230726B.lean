import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de juliol del 2023, que regula els requisits per poder rebre una gratificació anual per a la col·laboració amb el Departament d’Estadística (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230726B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [6], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 26 de juliol del 2023, que regula els requisits per poder rebre una gratificació anual per a la col·laboració amb el Departament d’Estadística

0 remisiones internas, 0 no resuelven. -/
theorem «R20230726B».remisiones : bienFormada «R20230726B» = true ∧ fallos «R20230726B» = [] := by
  decide +kernel

end AdLaw.Normas
