import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de novembre del 2021, pel qual s’aprova el Reglament relatiu a l’adopció de normes tècniques complementàries de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20211103A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, true⟩,
    ⟨1, 2097152000, none, true⟩,
    ⟨2, 2097152000, none, true⟩,
    ⟨3, 2097152000, none, true⟩,
    ⟨4, 2097152000, none, true⟩,
    ⟨5, 2097152000, none, true⟩,
    ⟨6, 2097152000, none, true⟩,
    ⟨7, 2097152000, none, true⟩]

/-- Reglament, del 3 de novembre del 2021, pel qual s’aprova el Reglament relatiu a l’adopció de normes tècniques complementàries de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió

8 remisiones internas, 0 no resuelven. -/
theorem «R20211103A».remisiones : bienFormada «R20211103A» = true ∧ fallos «R20211103A» = [] := by
  decide +kernel

end AdLaw.Normas
