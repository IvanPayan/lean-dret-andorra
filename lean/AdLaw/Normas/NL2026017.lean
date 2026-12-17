import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 17/2026, del 14 de juliol, d’establiment del procediment de dissolució administrativa sense liquidació de societats mercantils inactives. (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2026017» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [6], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨3, 2097152000, none, false⟩,
    ⟨4, 2097152000, none, false⟩,
    ⟨6, 2097152000, none, false⟩,
    ⟨10, 2097152000, none, false⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨9, 10485760000, none, false⟩,
    ⟨2, 14680064000, none, false⟩,
    ⟨5, 14680064000, none, false⟩,
    ⟨12, 16777216000, none, false⟩,
    ⟨7, 33554432000, some 1, false⟩,
    ⟨8, 33554432000, none, false⟩,
    ⟨11, 33554432000, none, false⟩]

/-- Llei 17/2026, del 14 de juliol, d’establiment del procediment de dissolució administrativa sense liquidació de societats mercantils inactives.

13 remisiones internas, 0 no resuelven. -/
theorem «L2026017».remisiones : bienFormada «L2026017» = true ∧ fallos «L2026017» = [] := by
  decide +kernel

end AdLaw.Normas
