import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de gener del 2022, de l’activitat de producció d’energia elèctrica en règim de concessió administrativa (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220112A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨50331648000, [1, 2, 4, 5], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨60817408000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨19, 4194304000, none, true⟩,
    ⟨1, 12582912000, some 5, true⟩,
    ⟨11, 18874368000, none, false⟩,
    ⟨0, 20971520000, none, true⟩,
    ⟨4, 20971520000, none, true⟩,
    ⟨7, 20971520000, some 3, false⟩,
    ⟨13, 20971520000, none, false⟩,
    ⟨12, 23068672000, none, true⟩,
    ⟨18, 23068672000, none, true⟩,
    ⟨3, 27262976000, none, false⟩,
    ⟨5, 27262976000, none, false⟩,
    ⟨6, 41943040000, none, false⟩,
    ⟨9, 41943040000, none, false⟩,
    ⟨16, 41943040000, none, false⟩,
    ⟨10, 44040192000, none, false⟩,
    ⟨2, 48234496000, none, false⟩,
    ⟨8, 48234496000, none, false⟩,
    ⟨15, 48234496000, none, false⟩,
    ⟨17, 48234496000, none, false⟩,
    ⟨14, 52428800000, none, false⟩]

/-- Reglament, del 12 de gener del 2022, de l’activitat de producció d’energia elèctrica en règim de concessió administrativa

20 remisiones internas, 0 no resuelven. -/
theorem «R20220112A».remisiones : bienFormada «R20220112A» = true ∧ fallos «R20220112A» = [] := by
  decide +kernel

end AdLaw.Normas
