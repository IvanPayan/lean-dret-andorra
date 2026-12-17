import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 de setembre del 2020, de reconeixement de la condició de família nombrosa i de família monoparental i del procediment per adquirir el títol acreditatiu (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200923B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 12582912000, some 2, false⟩,
    ⟨1, 18874368000, none, false⟩,
    ⟨4, 18874368000, none, true⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨3, 44040192000, none, true⟩]

/-- Reglament, del 23 de setembre del 2020, de reconeixement de la condició de família nombrosa i de família monoparental i del procediment per adquirir el títol acreditatiu

5 remisiones internas, 0 no resuelven. -/
theorem «R20200923B».remisiones : bienFormada «R20200923B» = true ∧ fallos «R20200923B» = [] := by
  decide +kernel

end AdLaw.Normas
