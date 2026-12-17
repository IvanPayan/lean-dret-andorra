import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 d'octubre del 2024, del sistema de compensacions dels funcionaris del Cos Especial de la Carrera Diplomàtica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20241002C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩]
  citas := [
    ⟨2, 6291456000, none, false⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨5, 10485760000, none, false⟩,
    ⟨4, 12582912000, none, false⟩,
    ⟨3, 14680064000, none, false⟩,
    ⟨0, 20971520000, none, false⟩]

/-- Reglament, del 2 d'octubre del 2024, del sistema de compensacions dels funcionaris del Cos Especial de la Carrera Diplomàtica

6 remisiones internas, 0 no resuelven. -/
theorem «R20241002C».remisiones : bienFormada «R20241002C» = true ∧ fallos «R20241002C» = [] := by
  decide +kernel

end AdLaw.Normas
