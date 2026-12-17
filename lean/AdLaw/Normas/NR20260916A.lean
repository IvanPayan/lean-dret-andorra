import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 16 de setembre del 2026, dels tràmits administratius de registre, dipòsit i publicitat dels resultats i desenvolupament del procés d’elecció de delegats dels assalariats i comitès d’empresa (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260916A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨3, 6291456000, none, false⟩,
    ⟨0, 10485760000, none, false⟩,
    ⟨1, 10485760000, some 1, false⟩,
    ⟨2, 12582912000, none, false⟩]

/-- Reglament, del 16 de setembre del 2026, dels tràmits administratius de registre, dipòsit i publicitat dels resultats i desenvolupament del procés d’elecció de delegats dels assalariats i comitès d’empresa

4 remisiones internas, 0 no resuelven. -/
theorem «R20260916A».remisiones : bienFormada «R20260916A» = true ∧ fallos «R20260916A» = [] := by
  decide +kernel

end AdLaw.Normas
