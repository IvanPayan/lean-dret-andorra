import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de setembre del 2018, que regula les condicions per al finançament públic dels medicaments d’alta complexitat (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180912A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7], false, true⟩]
  citas := [
    ⟨1, 12582912000, none, false⟩,
    ⟨0, 14680064000, none, false⟩]

/-- Reglament, del 12 de setembre del 2018, que regula les condicions per al finançament públic dels medicaments d’alta complexitat (Text refós sense caràcter oficial)

2 remisiones internas, 0 no resuelven. -/
theorem «R20180912A».remisiones : bienFormada «R20180912A» = true ∧ fallos «R20180912A» = [] := by
  decide +kernel

end AdLaw.Normas
