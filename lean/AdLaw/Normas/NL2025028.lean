import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 28/2025, de l’11 de desembre, per fer efectiu el dret a l’oblit sanitari (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2025028» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩]
  citas := [
    ⟨7, 6291456000, some 2, false⟩,
    ⟨8, 6291456000, some 4, false⟩,
    ⟨0, 8388608000, none, false⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨4, 8388608000, none, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨3, 12582912000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨6, 16777216000, none, false⟩]

/-- Llei 28/2025, de l’11 de desembre, per fer efectiu el dret a l’oblit sanitari

9 remisiones internas, 0 no resuelven. -/
theorem «L2025028».remisiones : bienFormada «L2025028» = true ∧ fallos «L2025028» = [] := by
  decide +kernel

end AdLaw.Normas
