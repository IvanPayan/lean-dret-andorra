import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de desembre del 2009, relatiu als controls oficials efectuats per garantir el compliment de la legislació alimentària i la normativa sobre la salut i el benestar dels animals (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20091202E» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨0, 25165824000, some 1, false⟩]

/-- Reglament, del 2 de desembre del 2009, relatiu als controls oficials efectuats per garantir el compliment de la legislació alimentària i la normativa sobre la salut i el benestar dels animals

1 remisiones internas, 0 no resuelven. -/
theorem «R20091202E».remisiones : bienFormada «R20091202E» = true ∧ fallos «R20091202E» = [] := by
  decide +kernel

end AdLaw.Normas
