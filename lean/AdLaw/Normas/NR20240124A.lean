import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 24 de gener del 2024, relatiu a l’adopció de normes tècniques de la Unió Europea aplicables en matèria de recuperació i de resolució d’entitats bancàries i d’empreses d’inversió (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240124A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, true⟩,
    ⟨1, 2097152000, none, true⟩,
    ⟨2, 2097152000, none, true⟩,
    ⟨3, 2097152000, none, true⟩,
    ⟨4, 2097152000, none, true⟩,
    ⟨5, 2097152000, none, true⟩,
    ⟨6, 2097152000, none, true⟩,
    ⟨7, 2097152000, none, true⟩,
    ⟨8, 2097152000, none, true⟩,
    ⟨9, 2097152000, none, true⟩,
    ⟨10, 2097152000, none, true⟩,
    ⟨11, 2097152000, none, true⟩,
    ⟨12, 2097152000, none, true⟩,
    ⟨13, 2097152000, none, true⟩,
    ⟨14, 2097152000, none, true⟩]

/-- Reglament, del 24 de gener del 2024, relatiu a l’adopció de normes tècniques de la Unió Europea aplicables en matèria de recuperació i de resolució d’entitats bancàries i d’empreses d’inversió

15 remisiones internas, 0 no resuelven. -/
theorem «R20240124A».remisiones : bienFormada «R20240124A» = true ∧ fallos «R20240124A» = [] := by
  decide +kernel

end AdLaw.Normas
