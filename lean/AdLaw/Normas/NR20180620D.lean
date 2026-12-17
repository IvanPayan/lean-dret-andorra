import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de juny del 2018, aplicable als proveïdors de serveis de pagaments, principalment, mesures per a facilitar l’automatització de pagaments entre Andorra i els estats membres de la Unió Europea (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180620D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩]
  citas := [
    ⟨2, 12582912000, none, true⟩,
    ⟨3, 12582912000, none, true⟩,
    ⟨0, 20971520000, none, false⟩,
    ⟨1, 23068672000, none, false⟩]

/-- Reglament, del 20 de juny del 2018, aplicable als proveïdors de serveis de pagaments, principalment, mesures per a facilitar l’automatització de pagaments entre Andorra i els estats membres de la Unió Europea (Text refós sense caràcter oficial)

4 remisiones internas, 0 no resuelven. -/
theorem «R20180620D».remisiones : bienFormada «R20180620D» = true ∧ fallos «R20180620D» = [] := by
  decide +kernel

end AdLaw.Normas
