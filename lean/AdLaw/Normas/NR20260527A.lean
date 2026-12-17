import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 27 de maig del 2026, del dret a la defensa i l’assistència tècnica lletrades (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260527A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [1, 2, 3], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨0, 4194304000, some 1, false⟩,
    ⟨1, 4194304000, some 1, false⟩,
    ⟨3, 4194304000, some 1, false⟩,
    ⟨4, 4194304000, some 1, false⟩,
    ⟨5, 4194304000, some 1, false⟩,
    ⟨6, 4194304000, some 1, false⟩,
    ⟨7, 4194304000, some 1, false⟩,
    ⟨8, 4194304000, some 1, false⟩,
    ⟨9, 4194304000, some 1, false⟩,
    ⟨23, 4194304000, some 1, false⟩,
    ⟨36, 4194304000, some 1, false⟩,
    ⟨22, 8388608000, some 1, false⟩,
    ⟨2, 10485760000, some 4, false⟩,
    ⟨10, 10485760000, some 4, false⟩,
    ⟨12, 10485760000, some 3, false⟩,
    ⟨13, 10485760000, some 4, false⟩,
    ⟨29, 12582912000, none, false⟩,
    ⟨30, 14680064000, none, false⟩,
    ⟨31, 16777216000, none, false⟩,
    ⟨32, 18874368000, none, false⟩,
    ⟨14, 25165824000, none, false⟩,
    ⟨16, 27262976000, some 3, false⟩,
    ⟨17, 27262976000, some 4, false⟩,
    ⟨18, 31457280000, some 2, false⟩,
    ⟨42, 31457280000, some 3, false⟩,
    ⟨43, 31457280000, some 4, false⟩,
    ⟨11, 35651584000, none, false⟩,
    ⟨15, 35651584000, none, false⟩,
    ⟨24, 37748736000, some 1, false⟩,
    ⟨33, 39845888000, none, false⟩,
    ⟨35, 39845888000, some 5, true⟩,
    ⟨38, 39845888000, some 3, false⟩,
    ⟨19, 41943040000, none, false⟩,
    ⟨25, 41943040000, none, false⟩,
    ⟨26, 41943040000, none, false⟩,
    ⟨27, 41943040000, none, false⟩,
    ⟨46, 41943040000, none, false⟩,
    ⟨20, 44040192000, none, false⟩,
    ⟨34, 46137344000, none, false⟩,
    ⟨28, 48234496000, none, false⟩,
    ⟨44, 48234496000, none, false⟩,
    ⟨45, 48234496000, none, false⟩,
    ⟨47, 48234496000, none, false⟩,
    ⟨37, 52428800000, some 5, false⟩,
    ⟨39, 52428800000, some 5, false⟩,
    ⟨21, 56623104000, some 4, false⟩,
    ⟨40, 62914560000, some 2, false⟩,
    ⟨41, 62914560000, some 3, false⟩]

/-- Reglament, del 27 de maig del 2026, del dret a la defensa i l’assistència tècnica lletrades

48 remisiones internas, 0 no resuelven. -/
theorem «R20260527A».remisiones : bienFormada «R20260527A» = true ∧ fallos «R20260527A» = [] := by
  decide +kernel

end AdLaw.Normas
