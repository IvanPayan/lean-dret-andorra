import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 8 d'octubre del 2014, referent a la regulació dels convenis per a la coordinació de les activitats estadístiques entre els organismes del Sistema estadístic, i la creació i la regulació del seu Registre (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20141008A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨1, 18874368000, none, false⟩]

/-- Reglament, del 8 d'octubre del 2014, referent a la regulació dels convenis per a la coordinació de les activitats estadístiques entre els organismes del Sistema estadístic, i la creació i la regulació del seu Registre

2 remisiones internas, 0 no resuelven. -/
theorem «R20141008A».remisiones : bienFormada «R20141008A» = true ∧ fallos «R20141008A» = [] := by
  decide +kernel

end AdLaw.Normas
