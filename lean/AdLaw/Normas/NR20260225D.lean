import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de febrer del 2026, del Programa de foment de la contractació i la formació pràctica en el si de l’empresa dels joves actius que han assolit les competències d’un programa d’inclusió sociolaboral (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260225D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, true⟩,
    ⟨1, 14680064000, none, true⟩,
    ⟨4, 25165824000, none, true⟩,
    ⟨3, 29360128000, none, true⟩,
    ⟨2, 33554432000, some 3, true⟩]

/-- Reglament, del 25 de febrer del 2026, del Programa de foment de la contractació i la formació pràctica en el si de l’empresa dels joves actius que han assolit les competències d’un programa d’inclusió sociolaboral

5 remisiones internas, 0 no resuelven. -/
theorem «R20260225D».remisiones : bienFormada «R20260225D» = true ∧ fallos «R20260225D» = [] := by
  decide +kernel

end AdLaw.Normas
