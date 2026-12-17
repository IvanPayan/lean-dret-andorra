import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de desembre del 2018, intern de funcionament del Comitè Tècnic com a òrgan consultiu del Govern d’Andorra en matèria de comptabilitat de les entitats operatives del sistema financer andorrà i dels organismes d’inversió col·lectiva de dret andorrà (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20181212C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 17 de desembre del 2018, intern de funcionament del Comitè Tècnic com a òrgan consultiu del Govern d’Andorra en matèria de comptabilitat de les entitats operatives del sistema financer andorrà i dels organismes d’inversió col·lectiva de dret andorrà

0 remisiones internas, 0 no resuelven. -/
theorem «R20181212C».remisiones : bienFormada «R20181212C» = true ∧ fallos «R20181212C» = [] := by
  decide +kernel

end AdLaw.Normas
