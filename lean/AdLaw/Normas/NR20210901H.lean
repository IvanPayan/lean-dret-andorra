import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’1 de setembre del 2021, sobre la tinença de gossos perillosos i gossos potencialment perillosos (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210901H» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨4, 6291456000, none, true⟩,
    ⟨6, 6291456000, none, true⟩,
    ⟨8, 6291456000, none, true⟩,
    ⟨10, 6291456000, some 1, true⟩,
    ⟨11, 6291456000, some 2, true⟩,
    ⟨12, 6291456000, none, true⟩,
    ⟨15, 6291456000, none, true⟩,
    ⟨18, 6291456000, none, true⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨3, 8388608000, some 1, true⟩,
    ⟨5, 8388608000, none, true⟩,
    ⟨7, 8388608000, none, true⟩,
    ⟨9, 8388608000, none, true⟩,
    ⟨13, 8388608000, none, true⟩,
    ⟨14, 8388608000, some 1, true⟩,
    ⟨16, 8388608000, none, true⟩,
    ⟨17, 8388608000, some 1, true⟩,
    ⟨19, 8388608000, none, true⟩,
    ⟨21, 8388608000, none, true⟩,
    ⟨23, 8388608000, none, true⟩,
    ⟨0, 10485760000, some 3, true⟩,
    ⟨20, 18874368000, none, true⟩,
    ⟨22, 18874368000, none, true⟩,
    ⟨24, 18874368000, none, true⟩]

/-- Reglament, de l’1 de setembre del 2021, sobre la tinença de gossos perillosos i gossos potencialment perillosos

25 remisiones internas, 0 no resuelven. -/
theorem «R20210901H».remisiones : bienFormada «R20210901H» = true ∧ fallos «R20210901H» = [] := by
  decide +kernel

end AdLaw.Normas
