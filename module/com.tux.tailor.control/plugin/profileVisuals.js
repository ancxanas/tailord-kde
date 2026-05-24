var _visuals = {
    "rainbow": {
        type: "effect",
        stripStops: [
            {pos:0.0,c:"#f00"},{pos:0.17,c:"#ff0"},{pos:0.33,c:"#0f0"},
            {pos:0.50,c:"#0ff"},{pos:0.67,c:"#00f"},{pos:0.83,c:"#f0f"},{pos:1.0,c:"#f00"}
        ]
    },
    "cycle": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#ff0055"},{pos:0.50,c:"#ffcc00"},{pos:1.0,c:"#7700ff"}]
    },
    "ocean": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#003366"},{pos:0.50,c:"#0066cc"},{pos:1.0,c:"#00ffaa"}]
    },
    "sunset": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#220022"},{pos:0.50,c:"#ff4400"},{pos:1.0,c:"#ffaa00"}]
    },
    "pastel": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#ffb3ba"},{pos:0.50,c:"#ffffba"},{pos:1.0,c:"#bae1ff"}]
    },
    "police": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#0033ff"},{pos:0.49,c:"#0033ff"},{pos:0.51,c:"#ff0000"},{pos:1.0,c:"#ff0000"}]
    },
    "strobe": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#fff"},{pos:0.50,c:"#ccc"},{pos:1.0,c:"#fff"}]
    },
    "warm-ambient": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#2a0a00"},{pos:0.50,c:"#ff9900"},{pos:1.0,c:"#ffcc66"}]
    },
    "snap-cycle": {
        type: "effect",
        stripStops: [{pos:0.0,c:"#00ffcc"},{pos:0.33,c:"#0077ff"},{pos:0.67,c:"#ff00aa"},{pos:1.0,c:"#ffcc00"}]
    },
    "static-red": {
        type: "static",
        stripStops: [{pos:0.0,c:"#cc0000"},{pos:1.0,c:"#cc0000"}]
    },
    "static-green": {
        type: "static",
        stripStops: [{pos:0.0,c:"#00cc33"},{pos:1.0,c:"#00cc33"}]
    },
    "static-blue": {
        type: "static",
        stripStops: [{pos:0.0,c:"#0033cc"},{pos:1.0,c:"#0033cc"}]
    },
    "static-purple": {
        type: "static",
        stripStops: [{pos:0.0,c:"#6600cc"},{pos:1.0,c:"#6600cc"}]
    },
    "static-warmwhite": {
        type: "static",
        stripStops: [{pos:0.0,c:"#ffcc88"},{pos:1.0,c:"#ffcc88"}]
    },
    "off": {
        type: "off",
        stripStops: [{pos:0.0,c:"#000"},{pos:1.0,c:"#000"}]
    }
};

function getVisuals(name) {
    return _visuals[name] || {type: "effect", stripStops: [{pos:0.0,c:"#444"},{pos:0.50,c:"#666"},{pos:1.0,c:"#444"}]};
}
