import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 18/2017, del 20 d’octubre, qualificada de transferències als comuns (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2017018» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], true, true⟩,
    ⟨31457280000, [], true, true⟩,
    ⟨33554432000, [], true, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], true, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩]
  citas := [
    ⟨7, 4194304000, none, false⟩,
    ⟨0, 18874368000, none, true⟩,
    ⟨1, 20971520000, none, true⟩,
    ⟨6, 20971520000, none, true⟩,
    ⟨2, 23068672000, none, true⟩,
    ⟨3, 25165824000, none, true⟩,
    ⟨4, 27262976000, none, true⟩,
    ⟨5, 35651584000, none, true⟩,
    ⟨8, 35651584000, none, true⟩]

/-- Llei 18/2017, del 20 d’octubre, qualificada de transferències als comuns (Text refós sense caràcter oficial)

9 remisiones internas, 0 no resuelven. -/
theorem «L2017018».remisiones : bienFormada «L2017018» = true ∧ fallos «L2017018» = [] := by
  decide +kernel

end AdLaw.Normas
