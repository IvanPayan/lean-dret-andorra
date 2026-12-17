import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 0: texto principal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c0» : Norma where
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
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩]
  citas := [
    ⟨2, 6291456000, none, true⟩,
    ⟨0, 8388608000, none, false⟩,
    ⟨1, 8388608000, none, false⟩]

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 0: texto principal

3 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c0».remisiones : bienFormada «R20081112B_c0» = true ∧ fallos «R20081112B_c0» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 1: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a la documentació necessària per a la matriculació o la modificació de les característiques d’un vehicle per reforma (ITC-ITV núm. 01) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c1» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 1: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a la documentació necessària per a la matriculació o la modificació de les característiques d’un vehicle per reforma (ITC-ITV núm. 01)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c1».remisiones : bienFormada «R20081112B_c1» = true ∧ fallos «R20081112B_c1» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 5: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a l’enllumenat i la senyalització dels vehicles (ITV-ITC núm. 02) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c5» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 5: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a l’enllumenat i la senyalització dels vehicles (ITV-ITC núm. 02)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c5».remisiones : bienFormada «R20081112B_c5» = true ∧ fallos «R20081112B_c5» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 6: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa als diferents sistemes de fre en els vehicles (ITV-ITC núm. 03) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c6» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 6: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa als diferents sistemes de fre en els vehicles (ITV-ITC núm. 03)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c6».remisiones : bienFormada «R20081112B_c6» = true ∧ fallos «R20081112B_c6» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 7: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa als accessoris exteriors dels vehicles automòbils (ITV-ITC núm. 04) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c7» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 7: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa als accessoris exteriors dels vehicles automòbils (ITV-ITC núm. 04)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c7».remisiones : bienFormada «R20081112B_c7» = true ∧ fallos «R20081112B_c7» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 8: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa a la direcció, la suspensió i el xassís dels vehicles automòbils (ITV-ITC núm. 05) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c8» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 8: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa a la direcció, la suspensió i el xassís dels vehicles automòbils (ITV-ITC núm. 05)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c8».remisiones : bienFormada «R20081112B_c8» = true ∧ fallos «R20081112B_c8» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 9: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa al condicionament interior i exterior dels vehicles automòbils (ITV-ITC núm. 06) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c9» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 9: Instrucció tècnica complementària de la inspecció tècnica de vehicles, relativa al condicionament interior i exterior dels vehicles automòbils (ITV-ITC núm. 06)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c9».remisiones : bienFormada «R20081112B_c9» = true ∧ fallos «R20081112B_c9» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 10: Instrucció tècnica complementària relativa a les plaques de matriculació i documentació obligatòria dels vehicles (ITV-ITC núm. 07) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c10» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 10: Instrucció tècnica complementària relativa a les plaques de matriculació i documentació obligatòria dels vehicles (ITV-ITC núm. 07)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c10».remisiones : bienFormada «R20081112B_c10» = true ∧ fallos «R20081112B_c10» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 11: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a les condicions tècniques que han de complir els vehicles destinats al transport públic o privat de passatgers i al transport escolar (ITV-ITC núm. 08) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c11» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 11: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a les condicions tècniques que han de complir els vehicles destinats al transport públic o privat de passatgers i al transport escolar (ITV-ITC núm. 08)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c11».remisiones : bienFormada «R20081112B_c11» = true ∧ fallos «R20081112B_c11» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 13: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a les emissions dels gasos contaminants produïts pels vehicles automòbils (ITV- ITC núm. 09). (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c13» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 13: Instrucció tècnica complementària de la inspecció tècnica de vehicles relativa a les emissions dels gasos contaminants produïts pels vehicles automòbils (ITV- ITC núm. 09).

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c13».remisiones : bienFormada «R20081112B_c13» = true ∧ fallos «R20081112B_c13» = [] := by
  decide +kernel

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 14: Instrucció tècnica complementària relativa als vehicles de tipus tren turístic (ITV- ITC núm. 10) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20081112B_c14» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 12 de novembre del 2008, de modificació del Reglament regulador de la inspecció tècnica de vehicles (Text refós sense caràcter oficial) — cuerpo 14: Instrucció tècnica complementària relativa als vehicles de tipus tren turístic (ITV- ITC núm. 10)

0 remisiones internas, 0 no resuelven. -/
theorem «R20081112B_c14».remisiones : bienFormada «R20081112B_c14» = true ∧ fallos «R20081112B_c14» = [] := by
  decide +kernel

end AdLaw.Normas
