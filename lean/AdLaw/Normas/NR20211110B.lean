import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de novembre del 2021, que regula la creació dels certificats digitals COVID-19 expedits per Andorra i l’acceptació de certificats COVID-19 emesos per tercers (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20211110B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩]
  citas := []

/-- Reglament, del 10 de novembre del 2021, que regula la creació dels certificats digitals COVID-19 expedits per Andorra i l’acceptació de certificats COVID-19 emesos per tercers

0 remisiones internas, 0 no resuelven. -/
theorem «R20211110B».remisiones : bienFormada «R20211110B» = true ∧ fallos «R20211110B» = [] := by
  decide +kernel

end AdLaw.Normas
