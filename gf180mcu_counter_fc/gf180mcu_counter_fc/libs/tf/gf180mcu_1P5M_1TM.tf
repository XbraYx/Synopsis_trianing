; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
; cmos 180nm MCU Milkyway technology file
; based on Design Manual Spec: DM-000013 Rev13
;
; Stack 5LM_1TM_11K
; 7 track
;
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; This Techfile contains no Parasitic Information.
; The unit resistance and unit thickness values are not correct.
; USE Appropriate TLUplus files for Parasitic Extraction. 
;
; Preferred routing directions:
; vertical:   Metal2 Metal4
; horizontal: Metal1 Metal3 Metal5
; optimized for 7 track library with above prefered routing directions
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

Technology	{
		name					= "gf180mcu_1P5M_1TM"
		date					= "Oct  9 2024"
		dielectric				= 3.45e-05
		unitTimeName			= "ns"
		timePrecision			= 1000
		unitLengthName			= "micron"
		lengthPrecision			= 1000
		gridResolution			= 5
		unitVoltageName			= "V"
		voltagePrecision		= 1000000
		unitCurrentName			= "mA"
		currentPrecision		= 1000000
		unitPowerName			= "mw"
		powerPrecision			= 1000000
		unitResistanceName		= "kohm"
		resistancePrecision		= 1000000
		unitCapacitanceName		= "pf"
		capacitancePrecision	= 1000000
		unitInductanceName		= "nh"
		inductancePrecision		= 100
		minBaselineTemperature	= 25
		nomBaselineTemperature	= 25
		maxBaselineTemperature	= 25
}

Color		27 {
		name				= "27"
		rgbDefined			= 1
		redIntensity			= 90
		greenIntensity			= 175
		blueIntensity			= 255
}

Color		43 {
		name				= "43"
		rgbDefined			= 1
		redIntensity			= 180
		greenIntensity			= 175
		blueIntensity			= 255
}

Color		47 {
		name				= "47"
		rgbDefined			= 1
		redIntensity			= 180
		greenIntensity			= 255
		blueIntensity			= 255
}

Tile		"unit7t" {
		width				= 0.56
		height				= 3.92
}

Tile		"unit9t" {
		width				= 0.56
		height				= 5.04
}

Layer		"Poly2" {
		layerNumber			= 30
		maskName			= "poly"
		isDefaultLayer		= 0
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "white"
		lineStyle			= "solid"
		pattern				= "blank"
		pitch				= 0
		defaultWidth			= 0
		minWidth			= 0
		minSpacing			= 0
}

Layer		"CON" {
		layerNumber			= 33
		maskName			= "polyCont"
		isDefaultLayer		= 0
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "27"
		lineStyle			= "solid"
		pattern				= "solid"
		pitch				= 0
		defaultWidth			= 0
		minWidth			= 0
		minSpacing			= 0
}

Layer		"Metal1" {
		layerNumber			= 34
		maskName			= "metal1"
		isDefaultLayer		= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "cyan"
		lineStyle			= "solid"
		pattern				= "dot"
		pitch				= 0.56
		defaultWidth			= 0.23

		/* Design Rule M1.1 */
		minWidth			= 0.23
		/* Design Rule M1.2a */
		minSpacing			= 0.23
		/* Design Rule M1.2b */
		fatTblDimension			= 2
		fatTblThreshold			= (0,   10)
		fatTblSpacing			= (0.23,0.3,
						   0.3, 0.3)
		/* Design Rule M1.3 */
		minArea				= 0.1444

		unitMinThickness		= 0.50
		unitNomThickness		= 0.55
		unitMaxThickness		= 0.60
}

Layer		"Via1" {
		layerNumber			= 35
		maskName			= "via1"
		isDefaultLayer		= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "43"
		lineStyle			= "solid"
		pattern				= "rectangleX"
		pitch				= 0
		defaultWidth		= 0.26
		minWidth			= 0.26
		/* Design Rule V1.2a */
		minSpacing			= 0.26
		/* For 4x4 via arrays */
		maxNumAdjacentCut	= 8
		adjacentCutRange	= 0.98
}

Layer		"Metal2" {
		layerNumber			= 36
		maskName			= "metal2"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "yellow"
		lineStyle			= "solid"
		pattern				= "dot"
		pitch				= 0.56
		defaultWidth			= 0.28
		/* Design Rule M2.1 */
		minWidth			= 0.28
		/* Design Rule M2.2a */
		minSpacing			= 0.28
		/* Design Rule M2.2b */
		fatTblDimension			= 2
		fatTblThreshold			= (0,   10)
		fatTblSpacing			= (0.28,0.3,
						   0.3, 0.3)
		/* Design Rule M2.3 */
		minArea				= 0.1444

		unitMinThickness		= 0.50
		unitNomThickness		= 0.55
		unitMaxThickness		= 0.60
}

Layer		"Via2" {
		layerNumber			= 38
		maskName			= "via2"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "blue"
		lineStyle			= "solid"
		pattern				= "blank"
		pitch				= 0
		defaultWidth			= 0.26
		minWidth			= 0.26
		/* Design Rule V2.2a */
		minSpacing			= 0.26
		/* For 4x4 via arrays */
		maxNumAdjacentCut	= 8
		adjacentCutRange	= 0.98
}

Layer		"Metal3" {
		layerNumber			= 42
		maskName			= "metal3"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "red"
		lineStyle			= "solid"
		pattern				= "wave"
		pitch				= 0.56
		defaultWidth			= 0.28
		/* Design Rule M3.1 */
		minWidth			= 0.28
		/* Design Rule M3.2a */
		minSpacing			= 0.28
		/* Design Rule M3.2b */
		fatTblDimension			= 2
		fatTblThreshold			= (0,   10)
		fatTblSpacing			= (0.28,0.3,
						   0.3, 0.3)
		/* Design Rule M3.3 */
		minArea				= 0.1444
		
		unitMinThickness		= 0.50
		unitNomThickness		= 0.55
		unitMaxThickness		= 0.60
}

Layer		"Via3" {
		layerNumber			= 40
		maskName			= "via3"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "yellow"
		lineStyle			= "solid"
		pattern				= "blank"
		pitch				= 0
		defaultWidth			= 0.26
		minWidth			= 0.26
		/* Design Rule V3.2a */
		minSpacing			= 0.26
		/* For 4x4 via arrays */
		maxNumAdjacentCut	= 8
		adjacentCutRange	= 0.98
}

Layer		"Metal4" {
		layerNumber			= 46
		maskName			= "metal4"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "green"
		lineStyle			= "solid"
		pattern				= "slash"
		pitch				= 0.56
		defaultWidth			= 0.28
		/* Design Rule M4.1 */
		minWidth			= 0.28
		/* Design Rule M4.2a */
		minSpacing			= 0.28
		/* Design Rule M4.2b */
		fatTblDimension			= 2
		fatTblThreshold			= (0,   10)
		fatTblSpacing			= (0.28,0.3,
						   0.3, 0.3)
		/* Design Rule M4.3 */
		minArea				= 0.1444
		
		unitMinThickness		= 0.50
		unitNomThickness		= 0.55
		unitMaxThickness		= 0.60
}

Layer		"Via4" {
		layerNumber			= 41
		maskName			= "via4"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "white"
		lineStyle			= "solid"
		pattern				= "rectangleX"
		pitch				= 0
		defaultWidth			= 0.26
		minWidth			= 0.26
		/* Design Rule V4.2a */
		minSpacing			= 0.26
		/* For 4x4 via arrays */
		maxNumAdjacentCut	= 8
		adjacentCutRange	= 0.98
}

Layer		"Metal5" {
		layerNumber			= 81
		maskName			= "metal5"
		isDefaultLayer			= 1
		visible				= 1
		selectable			= 1
		blink				= 0
		color				= "47"
		lineStyle			= "solid"
		pattern				= "dot"
		pitch				= 0.9
		defaultWidth			= 0.44
		/* Design Rule MT.1 */
		minWidth			= 0.44
		/* Design Rule MT.2a */
		minSpacing			= 0.46
		
		fatTblDimension			= 2
		fatTblThreshold			= (0,10.005)
		fatTblSpacing			= (0.46,0.6,
						   0.6,0.6)
		/* Design Rule MT.4 */
		minArea				= 0.5625
		
		unitMinThickness		= 0.99
		unitNomThickness		= 0.99
		unitMaxThickness		= 0.99
}

/**************************************
 * Cross shaped vias ("+" shape)
 **************************************/
ContactCode	"Via1Cross" {
		contactCodeNumber		= 10
		cutLayer				= "Via1"
		lowerLayer				= "Metal1"
		upperLayer				= "Metal2"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.01
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.00
}

ContactCode	"Via2Cross" {
		contactCodeNumber		= 20
		cutLayer				= "Via2"
		lowerLayer				= "Metal2"
		upperLayer				= "Metal3"
		isDefaultContact		= 1

		/* Rule V2.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V2.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.01
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}

ContactCode	"Via3Cross" {
		contactCodeNumber		= 30
		cutLayer				= "Via3"
		lowerLayer				= "Metal3"
		upperLayer				= "Metal4"
		isDefaultContact		= 1

		/* Rule V3.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V3.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.01
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}

ContactCode	"Via4Cross" {
		contactCodeNumber		= 40
		cutLayer				= "Via4"
		lowerLayer				= "Metal4"
		upperLayer				= "Metal5"
		isDefaultContact		= 1

		/* Rule V3.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V3.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.01
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}


/**************************************
 * Non-Cross shaped vias ("-" shape)
 **************************************/
ContactCode	"Via1NCross" {
		contactCodeNumber		= 11
		cutLayer				= "Via1"
		lowerLayer				= "Metal1"
		upperLayer				= "Metal2"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.01
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.00
}

ContactCode	"Via2NCross" {
		contactCodeNumber		= 21
		cutLayer				= "Via2"
		lowerLayer				= "Metal2"
		upperLayer				= "Metal3"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.01
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}

ContactCode	"Via3NCross" {
		contactCodeNumber		= 31
		cutLayer				= "Via3"
		lowerLayer				= "Metal3"
		upperLayer				= "Metal4"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.01
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}

ContactCode	"Via4NCross" {
		contactCodeNumber		= 41
		cutLayer				= "Via4"
		lowerLayer				= "Metal4"
		upperLayer				= "Metal5"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2a: min. via spacing is 0.26µm */
		minCutSpacing			= 0.26
		/* For 4x4 via arrays, other spacing rules apply */
		maxNumRows				= 3
		viaFarmSpacing			= 0.66

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.01
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.01
}


/**************************************
 * Via Arrays >= 4x4
 **************************************/
ContactCode	"Via1Array" {
		contactCodeNumber		= 12
		cutLayer				= "Via1"
		lowerLayer				= "Metal1"
		upperLayer				= "Metal2"
		isDefaultContact		= 1

		/* Rule V1.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V1.2b: min. via 4x4 spacing is 0.36µm */
		minCutSpacing			= 0.36

		/* This rule applies only to 4(x4) via arrays */
		minNumRows				= 4

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.06
}

ContactCode	"Via2Array" {
		contactCodeNumber		= 22
		cutLayer				= "Via2"
		lowerLayer				= "Metal2"
		upperLayer				= "Metal3"
		isDefaultContact		= 1

		/* Rule V2.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V2.2b: min. via 4x4 spacing is 0.36µm */
		minCutSpacing			= 0.36

		/* This rule applies only to 4(x4) via arrays */
		minNumRows				= 4

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.06
}

ContactCode	"Via3Array" {
		contactCodeNumber		= 32
		cutLayer				= "Via3"
		lowerLayer				= "Metal3"
		upperLayer				= "Metal4"
		isDefaultContact		= 1

		/* Rule V3.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V3.2b: min. via 4x4 spacing is 0.36µm */
		minCutSpacing			= 0.36

		/* This rule applies only to 4(x4) via arrays */
		minNumRows				= 4

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.06
}

ContactCode	"Via4Array" {
		contactCodeNumber		= 42
		cutLayer				= "Via4"
		lowerLayer				= "Metal4"
		upperLayer				= "Metal5"
		isDefaultContact		= 1

		/* Rule V4.1: Min/max via size is 0.26µm */
		cutWidth				= 0.26
		cutHeight				= 0.26
		/* Rule V4.2b: min. via 4x4 spacing is 0.36µm */
		minCutSpacing			= 0.36

		/* This rule applies only to 4(x4) via arrays */
		minNumRows				= 4

		upperLayerEncWidth		= 0.06
		upperLayerEncHeight		= 0.06
		lowerLayerEncWidth		= 0.06
		lowerLayerEncHeight		= 0.06
}


DensityRule	{
		layer				= "Metal1"
		windowSize			= 200
		minDensity			= 30
}

DensityRule	{
		layer				= "Metal2"
		windowSize			= 200
		minDensity			= 30
}

DensityRule	{
		layer				= "Metal3"
		windowSize			= 200
		minDensity			= 30
}

DensityRule	{
		layer				= "Metal4"
		windowSize			= 200
		minDensity			= 30
}

DensityRule	{
		layer				= "Metal5"
		windowSize			= 200
		minDensity			= 30
}
