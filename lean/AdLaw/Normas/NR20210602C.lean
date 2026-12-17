import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de juny del 2021, de l’actuació administrativa automatitzada (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210602C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨3, 6291456000, some 3, true⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨2, 14680064000, none, false⟩,
    ⟨1, 16777216000, none, false⟩]

/-- Reglament, del 2 de juny del 2021, de l’actuació administrativa automatitzada (Text refós sense caràcter oficial)

5 remisiones internas, 0 no resuelven. -/
theorem «R20210602C».remisiones : bienFormada «R20210602C» = true ∧ fallos «R20210602C» = [] := by
  decide +kernel

end AdLaw.Normas
