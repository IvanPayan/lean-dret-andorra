import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de maig del 2026, que estableix els requisits d’accés, el procediment d’adjudicació, les condicions d’estada i els mecanismes de valoració i seguiment dels recursos d’habitatge de salut mental amb suport (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260506A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := [
    ⟨3, 10485760000, none, false⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨5, 10485760000, none, false⟩,
    ⟨0, 14680064000, none, false⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨2, 18874368000, none, false⟩,
    ⟨8, 18874368000, none, false⟩,
    ⟨7, 23068672000, none, false⟩]

/-- Reglament, del 6 de maig del 2026, que estableix els requisits d’accés, el procediment d’adjudicació, les condicions d’estada i els mecanismes de valoració i seguiment dels recursos d’habitatge de salut mental amb suport

9 remisiones internas, 0 no resuelven. -/
theorem «R20260506A».remisiones : bienFormada «R20260506A» = true ∧ fallos «R20260506A» = [] := by
  decide +kernel

end AdLaw.Normas
