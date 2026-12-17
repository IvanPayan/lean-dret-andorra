import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 d’abril del 2026, pel qual es regulen els laboratoris d’anàlisis clíniques i els centres d’obtenció de mostres biològiques (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260422B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩]
  citas := [
    ⟨0, 12582912000, some 3, false⟩,
    ⟨4, 12582912000, some 3, true⟩,
    ⟨1, 27262976000, none, false⟩,
    ⟨2, 29360128000, none, false⟩,
    ⟨3, 29360128000, none, true⟩]

/-- Reglament, del 22 d’abril del 2026, pel qual es regulen els laboratoris d’anàlisis clíniques i els centres d’obtenció de mostres biològiques

5 remisiones internas, 0 no resuelven. -/
theorem «R20260422B».remisiones : bienFormada «R20260422B» = true ∧ fallos «R20260422B» = [] := by
  decide +kernel

end AdLaw.Normas
