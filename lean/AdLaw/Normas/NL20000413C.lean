import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de la radiodifusió i televisió pública i de creació de la societat pública Ràdio i Televisió d’Andorra SA, del 13 d’abril del 2000 (Text refós sense caràcter oficial) — cuerpo 0: texto principal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20000413C_c0» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], true, true⟩,
    ⟨14680064000, [], true, true⟩,
    ⟨16777216000, [], true, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [], false, true⟩]
  citas := []

/-- Llei de la radiodifusió i televisió pública i de creació de la societat pública Ràdio i Televisió d’Andorra SA, del 13 d’abril del 2000 (Text refós sense caràcter oficial) — cuerpo 0: texto principal

0 remisiones internas, 0 no resuelven. -/
theorem «L20000413C_c0».remisiones : bienFormada «L20000413C_c0» = true ∧ fallos «L20000413C_c0» = [] := by
  decide +kernel

/-- Llei de la radiodifusió i televisió pública i de creació de la societat pública Ràdio i Televisió d’Andorra SA, del 13 d’abril del 2000 (Text refós sense caràcter oficial) — cuerpo 2: Estatuts de la societat pública Ràdio i Televisió d’Andorra, SA (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20000413C_c2» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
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
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩]
  citas := []

/-- Llei de la radiodifusió i televisió pública i de creació de la societat pública Ràdio i Televisió d’Andorra SA, del 13 d’abril del 2000 (Text refós sense caràcter oficial) — cuerpo 2: Estatuts de la societat pública Ràdio i Televisió d’Andorra, SA

0 remisiones internas, 0 no resuelven. -/
theorem «L20000413C_c2».remisiones : bienFormada «L20000413C_c2» = true ∧ fallos «L20000413C_c2» = [] := by
  decide +kernel

end AdLaw.Normas
