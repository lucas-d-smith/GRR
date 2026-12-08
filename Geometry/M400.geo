//M400.geo
//Last Updated Dec 02, 2026 by LDS

// Modelling H3D M400i detector
// Consists of 4 CZT bars with dimensions ~2.1 x 2.1 x 1 cm^3, 
// according to Google AI overview 

// Enclosure dimensions (half-lengths)
Constant BoxWidth 2.85
Constant BoxLength 5.1

// CZT Bar dimensions
Constant BarWidth 1.05
Constant BarLength 0.5

// Bar-enclosure edge separation
Constant SepDist .5

Volume M400Enclosure
//M400Enclosure.Material Alu6061
M400Enclosure.Material Vacuum
M400Enclosure.Visibility 1
M400Enclosure.Shape BRIK BoxLength BoxWidth BoxWidth
M400Enclosure.Color 7

M400Enclosure.Position BoxLength {-BoxWidth/2} {-BoxWidth/2}             
//Places detector enclosure face at x=0, and offsets so spot hits middle of bar 1

M400Enclosure.Mother WorldVolume

Volume CZTBar
CZTBar.Material CZT
CZTBar.Visibility 1
CZTBar.Shape BRIK BarLength BarWidth BarWidth
CZTBar.Color 9

CZTBar.Copy CZTBar1
CZTBar1.Position {-BoxLength+SepDist+BarLength} {BoxWidth/2} {BoxWidth/2}
CZTBar1.Mother M400Enclosure

CZTBar.Copy CZTBar2
CZTBar2.Position {-BoxLength+SepDist+BarLength} {-BoxWidth/2} {BoxWidth/2}
CZTBar2.Mother M400Enclosure

CZTBar.Copy CZTBar3
CZTBar3.Position {-BoxLength+SepDist+BarLength} {BoxWidth/2} {-BoxWidth/2}
CZTBar3.Mother M400Enclosure

CZTBar.Copy CZTBar4
CZTBar4.Position {-BoxLength+SepDist+BarLength} {-BoxWidth/2} {-BoxWidth/2}
CZTBar4.Mother M400Enclosure