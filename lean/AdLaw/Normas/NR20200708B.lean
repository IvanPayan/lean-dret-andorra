import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 de juliol del 2020, dels vedats temporals de caça i les zones d’activitat humana per a la temporada de caça 2020-2021 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200708B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 8 de juliol del 2020, dels vedats temporals de caça i les zones d’activitat humana per a la temporada de caça 2020-2021 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «R20200708B».remisiones : bienFormada «R20200708B» = true ∧ fallos «R20200708B» = [] := by
  decide +kernel

end AdLaw.Normas
