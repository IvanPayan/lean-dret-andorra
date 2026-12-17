import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de juliol del 2026, relatiu a l’adopció de normes tècniques complementàries de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió. (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260722C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩]
  citas := [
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
    ⟨0, 192937984000, some 3, true⟩]

/-- Reglament, del 22 de juliol del 2026, relatiu a l’adopció de normes tècniques complementàries de la Unió Europea aplicables en matèria de solvència, liquiditat i supervisió prudencial d’entitats bancàries i empreses d’inversió.

12 remisiones internas, 1 no resuelven:
* cita 0: Article 1. Referenciació de normes tècniques aplicables → «article 92, apartat 3» (explícita): `articuloNoExiste` -/
theorem «R20260722C».remisiones : bienFormada «R20260722C» = true ∧ fallos «R20260722C» = [
      ⟨0, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
