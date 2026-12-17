import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 d'abril del 2026, de desenvolupament del capítol cinquè de la Llei per l’erradicació de la violència de gènere i de la violència domèstica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260415A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨1, 6291456000, some 1, true⟩,
    ⟨2, 6291456000, some 1, true⟩,
    ⟨3, 10485760000, none, true⟩,
    ⟨0, 16777216000, some 2, true⟩,
    ⟨4, 18874368000, none, true⟩,
    ⟨5, 18874368000, some 3, true⟩]

/-- Reglament, del 15 d'abril del 2026, de desenvolupament del capítol cinquè de la Llei per l’erradicació de la violència de gènere i de la violència domèstica

6 remisiones internas, 0 no resuelven. -/
theorem «R20260415A».remisiones : bienFormada «R20260415A» = true ∧ fallos «R20260415A» = [] := by
  decide +kernel

end AdLaw.Normas
