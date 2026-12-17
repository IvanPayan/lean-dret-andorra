import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 7 de desembre del 2022, sobre les disposicions en matèria social en el sector del transport per carretera (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221207B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨8, 14680064000, none, false⟩,
    ⟨10, 14680064000, some 1, false⟩,
    ⟨11, 14680064000, some 2, false⟩,
    ⟨4, 16777216000, none, false⟩,
    ⟨1, 18874368000, some 6, false⟩,
    ⟨5, 18874368000, none, false⟩,
    ⟨12, 18874368000, some 2, false⟩,
    ⟨9, 20971520000, none, false⟩,
    ⟨6, 29360128000, none, false⟩,
    ⟨7, 29360128000, none, false⟩,
    ⟨14, 29360128000, none, false⟩,
    ⟨13, 33554432000, none, false⟩,
    ⟨16, 33554432000, none, false⟩,
    ⟨15, 35651584000, none, false⟩]

/-- Reglament, del 7 de desembre del 2022, sobre les disposicions en matèria social en el sector del transport per carretera

17 remisiones internas, 0 no resuelven. -/
theorem «R20221207B».remisiones : bienFormada «R20221207B» = true ∧ fallos «R20221207B» = [] := by
  decide +kernel

end AdLaw.Normas
