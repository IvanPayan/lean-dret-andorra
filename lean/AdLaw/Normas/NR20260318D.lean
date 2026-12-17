import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de març del 2026, de l’avaluació de l’acompliment de l’Administració general (AvAc) (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260318D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩]
  citas := [
    ⟨6, 2097152000, some 3, false⟩,
    ⟨1, 4194304000, some 2, false⟩,
    ⟨3, 8388608000, some 5, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨7, 12582912000, some 2, false⟩,
    ⟨8, 16777216000, some 1, false⟩,
    ⟨9, 16777216000, some 2, false⟩,
    ⟨10, 20971520000, some 1, false⟩,
    ⟨11, 20971520000, none, false⟩,
    ⟨4, 23068672000, none, false⟩,
    ⟨5, 35651584000, some 3, false⟩,
    ⟨0, 37748736000, none, false⟩]

/-- Reglament, del 18 de març del 2026, de l’avaluació de l’acompliment de l’Administració general (AvAc) (Text refós sense caràcter oficial)

12 remisiones internas, 0 no resuelven. -/
theorem «R20260318D».remisiones : bienFormada «R20260318D» = true ∧ fallos «R20260318D» = [] := by
  decide +kernel

end AdLaw.Normas
