// every thing in the simulation

{
name: "GEO",
index: "world",
valid_begin: [0.0, 0.0],
valid_end: [0.0, 0.0],
mother: "", // world volume has no mother
type: "box",
size: [700.0, 700.0, 700.0], // mm, half-length
material: "air",
invisible: 1,
}

// the box that we see(the liquide argon)

{
name: "GEO",
index: "inner_surface",
valid_begin: [0.0, 0.0],
valid_end: [0.0, 0.0],
mother: "world",
type: "box",
size: [600.0,600.0,600.0],
position: [0.0, 0.0, 0.0],
material: "LAr",
color:[1, 1, 1, 0.3] // blue
drawstyle: "solid"
}

// Photon generation volume immediately in front of the PTP layer.
{
  name: "GEO",
  index: "genVol",
  valid_begin: [0,0],
  valid_end: [0,0],
  mother: "inner_surface",
  type: "box",
  size: [0.001, 300.0, 300.0],
  position: [-4.403, 0.0, 0.0], // [-4.503, 0.0, 0.0]
  material: "air",
  color:[1, 1, 1, 0.3] 
  drawstyle: "solid"
}


// PTP layer directly touching the left face of the WLS.
{
  name: "GEO",
  index: "PTP",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "substrate",
  type: "PTPCoating",
  box_length: 0.001,
  box_width: 225.0,
  box_thickness: 247.5,
  position: [-12.501, 0.0, 0.0],
  coating_material: "PTP",
  material: "PTP",
  finish: "polished",
  surfaceType: "dielectric_dielectric",
  sigma_alpha: 0.0,
  coating_color:[1.0, 0.0, 0.0, 0.3] // red
  drawstyle: "solid"
}


 // Putting SiPMs and reflector at the first (right next to pTP) layer
 {
  name: "GEO",
  index: "sipm_side2",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "pmtarray",
  pmt_model: "sipm2",
  pmt_detector_type: "idpmt",
  sensitive_detector: "/mydet/pmt/inner",
  pos_table: "PMTINFO_sipm2", 
  color: [0.8, 0.8, 0.8, 0.3] 
  orientation: "manual",
 }
 {
  name: "GEO",
  index: "reflector2",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "box",
  size: [0.5, 225.0, 247.5],
  position: [-6.0, 0.0, 0.0],
  material: "glass",
  color:[1.0, 1.0, 1.0, 0.2] 
  drawstyle: "solid"
 }
 {
  name: "GEO",
  index: "reflector2_zpos",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "box",
  size: [3.0, 225.0, 0.5],
  position: [-9.5, 0.0, 248.0],
  material: "glass",
  color: [1.0, 1.0, 1.0, 0.2],
  drawstyle: "solid"
 }
 {
  name: "GEO",
  index: "reflector2_zneg",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "box",
  size: [3.0, 225.0, 0.5],
  position: [-9.5, 0.0, -252.0],
  material: "glass",
  color: [1.0, 1.0, 1.0, 0.2],
  drawstyle: "solid"
 }
 {
  name: "GEO",
  index: "reflector2_ypos",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "box",
  size: [3.0, 0.5, 247.0 ],
  position: [-9.5, 225.5, 0.0],
  material: "glass",
  color: [1.0, 1.0, 1.0, 0.2],
  drawstyle: "solid"
 }
 {
  name: "GEO",
  index: "reflector2_yneg",
  valid_begin: [0.0, 0.0],
  valid_end: [0.0, 0.0],
  mother: "inner_surface",
  type: "box",
  size: [3.0, 0.5, 247.0],
  position: [-9.5, -225.5, 0.0],
  material: "glass",
  color: [1.0, 1.0, 1.0, 0.2],
  drawstyle: "solid"
 }
