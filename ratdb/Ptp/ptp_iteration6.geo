// Iteration 6: iteration 5 avec des bandes ESR aux intervalles entre SiPM.
// Les bandes couvrent aussi les petits espaces aux deux extremites de chaque range.
// Leur epaisseur geometrique de 0.01 mm est un choix de navigation, pas une
// specification du film Vikuiti; la reflection est definie par delta_esr.

{
  name: "GEO",
  index: "world",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "",
  type: "box",
  size: [1000.0, 1000.0, 1000.0],
  material: "air",
  invisible: 1
}

// Volume commun de LAr, suffisamment grand pour contenir pile, SiPM et ESR.
{
  name: "GEO",
  index: "LAr_main",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "world",
  type: "box",
  size: [20.0, 250.0, 250.0],
  position: [0.0, 0.0, 0.0],
  material: "LAr",
  color: [0.35, 0.55, 0.8, 0.15],
  drawstyle: "solid"
}

// Film pTP existant, epaisseur totale 0.002 mm.
{
  name: "GEO",
  index: "PTP",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "PTPCoating",
  box_length: 0.001,
  box_width: 225.0,
  box_thickness: 247.5,
  position: [-5.0, 0.0, 0.0],
  material: "PTP",
  coating_material: "PTP",
  finish: "polished",
  model: "unified",
  surfaceType: "dielectric_dielectric",
  polish: 1.0,
  sigma_alpha: 0.0,
  coating_color: [0.9, 0.15, 0.15, 0.8],
  drawstyle: "solid"
}

// Silice fondue de 1.75 mm, accollee au pTP.
{
  name: "GEO",
  index: "Fused_Silica_Substrate",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.875, 225.0, 247.5],
  position: [-4.124, 0.0, 0.0],
  material: "delta_fused_silica",
  color: [0.65, 0.8, 0.95, 0.45],
  drawstyle: "solid"
}

// Gap LAr de 1.0 mm entre silice et PMMA: il est rempli par LAr_main.

// Guide PMMA FB118 / BBT de 5.5 mm.
{
  name: "GEO",
  index: "PMMA_BBT_FB118",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 225.0, 247.5],
  position: [0.501, 0.0, 0.0],
  material: "delta_pmma_bbt",
  color: [0.1, 0.75, 0.35, 0.35],
  drawstyle: "solid"
}

// Reflecteur PTFE de 2 mm, avec 1 mm de LAr entre lui et le PMMA.
{
  name: "GEO",
  index: "PTFE_back_reflector",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [1.0, 225.0, 247.5],
  position: [5.251, 0.0, 0.0],
  material: "delta_ptfe",
  surface: "delta_ptfe",
  color: [0.95, 0.95, 0.95, 0.6],
  drawstyle: "solid"
}

// Bandes speculaires ESR placees uniquement dans les espaces non photosensibles.
// Chaque bande est limitee en X a la hauteur du PMMA et en Z a un intervalle.
{
  name: "GEO",
  index: "ESR_minus_01",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -246.927273000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_02",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -237.781818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_03",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -228.636363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_04",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -219.490909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_05",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -210.345454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_06",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -201.200000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_07",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -192.054545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_08",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -182.909091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_09",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -173.763636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_10",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -164.618182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_11",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -155.472727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_12",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -146.327272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_13",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -137.181818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_14",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -128.036363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_15",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -118.890909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_16",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -109.745454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_17",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -100.600000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_18",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -91.454545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_19",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -82.309091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_20",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -73.163636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_21",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -64.018182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_22",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -54.872727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_23",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -45.727272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_24",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -36.581818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_25",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -27.436363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_26",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -18.290909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_27",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, -9.145454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_28",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 0.000000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_29",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 9.145454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_30",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 18.290909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_31",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 27.436363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_32",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 36.581818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_33",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 45.727272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_34",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 54.872727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_35",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 64.018182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_36",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 73.163636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_37",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 82.309091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_38",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 91.454545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_39",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 100.600000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_40",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 109.745454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_41",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 118.890909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_42",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 128.036363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_43",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 137.181818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_44",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 146.327272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_45",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 155.472727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_46",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 164.618182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_47",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 173.763636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_48",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 182.909091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_49",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 192.054545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_50",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 201.200000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_51",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 210.345454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_52",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 219.490909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_53",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 228.636363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_54",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 237.781818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_minus_55",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, -225.005, 246.927273000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_01",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -246.927273000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_02",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -237.781818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_03",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -228.636363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_04",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -219.490909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_05",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -210.345454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_06",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -201.200000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_07",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -192.054545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_08",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -182.909091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_09",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -173.763636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_10",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -164.618182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_11",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -155.472727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_12",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -146.327272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_13",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -137.181818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_14",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -128.036363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_15",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -118.890909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_16",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -109.745454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_17",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -100.600000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_18",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -91.454545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_19",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -82.309091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_20",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -73.163636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_21",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -64.018182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_22",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -54.872727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_23",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -45.727272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_24",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -36.581818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_25",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -27.436363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_26",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -18.290909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_27",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, -9.145454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_28",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 0.000000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_29",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 9.145454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_30",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 18.290909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_31",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 27.436363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_32",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 36.581818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_33",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 45.727272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_34",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 54.872727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_35",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 64.018182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_36",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 73.163636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_37",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 82.309091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_38",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 91.454545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_39",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 100.600000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_40",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 109.745454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_41",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 118.890909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_42",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 128.036363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_43",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 137.181818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_44",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 146.327272500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_45",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 155.472727500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_46",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 164.618182000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_47",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 173.763636500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_48",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 182.909091000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_49",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 192.054545500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_50",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 201.200000000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_51",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 210.345454500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_52",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 219.490909000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_53",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 228.636363500],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_54",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 237.781818000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

{
  name: "GEO",
  index: "ESR_plus_55",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [2.75, 0.005, 0.572727000],
  position: [0.501, 225.005, 246.927273000],
  material: "delta_esr",
  surface: "delta_esr",
  color: [0.9, 0.9, 0.95, 0.85],
  drawstyle: "solid"
}

// 108 SiPM, 54 par bord, avec les normales dirigees vers +/-Y.
{
  name: "GEO",
  index: "sipm_edges",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "pmtarray",
  pmt_model: "advanced_delta_sipm",
  pmt_detector_type: "idpmt",
  sensitive_detector: "/mydet/pmt/inner",
  pos_table: "PMTINFO_iteration5",
  orientation: "manual",
  color: [0.8, 0.85, 0.9, 0.9]
}

// Source a 0.1 mm en amont du pTP.
{
  name: "GEO",
  index: "genVol",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.001, 1.0, 1.0],
  position: [-5.101, 0.0, 0.0],
  material: "air",
  color: [1.0, 0.8, 0.1, 0.8],
  drawstyle: "solid"
}
