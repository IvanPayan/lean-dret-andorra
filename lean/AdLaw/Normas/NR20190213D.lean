import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 13 de febrer del 2019, regulador dels requisits per obtenir el certificat d’aptitud per a l’exercici de la professió d’advocat (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190213D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩]
  citas := [
    ⟨22, 4194304000, none, true⟩,
    ⟨31, 4194304000, none, true⟩,
    ⟨1, 8388608000, none, true⟩,
    ⟨15, 8388608000, none, true⟩,
    ⟨2, 10485760000, none, true⟩,
    ⟨6, 10485760000, some 1, false⟩,
    ⟨7, 10485760000, some 1, false⟩,
    ⟨8, 10485760000, some 1, false⟩,
    ⟨9, 10485760000, some 1, false⟩,
    ⟨10, 10485760000, some 1, false⟩,
    ⟨11, 10485760000, some 1, false⟩,
    ⟨13, 10485760000, some 1, true⟩,
    ⟨14, 10485760000, some 1, false⟩,
    ⟨16, 10485760000, none, true⟩,
    ⟨20, 10485760000, some 1, true⟩,
    ⟨23, 10485760000, some 1, true⟩,
    ⟨24, 10485760000, some 1, true⟩,
    ⟨25, 10485760000, some 1, true⟩,
    ⟨27, 10485760000, some 1, true⟩,
    ⟨29, 10485760000, some 1, true⟩,
    ⟨32, 10485760000, some 1, true⟩,
    ⟨12, 12582912000, none, true⟩,
    ⟨3, 14680064000, none, true⟩,
    ⟨17, 14680064000, none, true⟩,
    ⟨0, 16777216000, none, true⟩,
    ⟨4, 16777216000, none, true⟩,
    ⟨18, 16777216000, none, true⟩,
    ⟨21, 16777216000, none, true⟩,
    ⟨28, 16777216000, none, true⟩,
    ⟨30, 16777216000, none, true⟩,
    ⟨5, 18874368000, none, true⟩,
    ⟨19, 18874368000, none, true⟩,
    ⟨26, 23068672000, some 1, true⟩]

/-- Reglament, del 13 de febrer del 2019, regulador dels requisits per obtenir el certificat d’aptitud per a l’exercici de la professió d’advocat (Text refós sense caràcter oficial)

33 remisiones internas, 0 no resuelven. -/
theorem «R20190213D».remisiones : bienFormada «R20190213D» = true ∧ fallos «R20190213D» = [] := by
  decide +kernel

end AdLaw.Normas
