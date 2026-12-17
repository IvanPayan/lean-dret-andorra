import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de gener del 2007, de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20070117B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨3, 6291456000, some 3, false⟩,
    ⟨7, 8388608000, some 11, false⟩,
    ⟨8, 8388608000, some 10, false⟩,
    ⟨2, 12582912000, none, false⟩,
    ⟨0, 14680064000, some 9, false⟩,
    ⟨4, 14680064000, none, false⟩,
    ⟨5, 23068672000, none, false⟩,
    ⟨6, 25165824000, none, false⟩]

/-- Reglament, del 17 de gener del 2007, de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries (Text refós sense caràcter oficial)

9 remisiones internas, 0 no resuelven. -/
theorem «R20070117B».remisiones : bienFormada «R20070117B» = true ∧ fallos «R20070117B» = [] := by
  decide +kernel

end AdLaw.Normas
