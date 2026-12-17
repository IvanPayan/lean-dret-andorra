import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 24 de novembre del 2021, del comitè mèdic del Cos de Prevenció i Extinció d’Incendis i Salvaments (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20211124D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨4, 4194304000, none, false⟩,
    ⟨5, 4194304000, none, false⟩,
    ⟨6, 4194304000, none, false⟩,
    ⟨10, 4194304000, none, false⟩,
    ⟨11, 4194304000, none, false⟩,
    ⟨2, 10485760000, some 2, false⟩,
    ⟨7, 12582912000, some 2, false⟩,
    ⟨8, 12582912000, some 3, false⟩,
    ⟨9, 12582912000, some 4, false⟩,
    ⟨3, 14680064000, none, false⟩]

/-- Reglament, del 24 de novembre del 2021, del comitè mèdic del Cos de Prevenció i Extinció d’Incendis i Salvaments

12 remisiones internas, 0 no resuelven. -/
theorem «R20211124D».remisiones : bienFormada «R20211124D» = true ∧ fallos «R20211124D» = [] := by
  decide +kernel

end AdLaw.Normas
