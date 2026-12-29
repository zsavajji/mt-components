/* 
   Multitap-style English ITU keyboard
*/

var itu_normal_en = {
    units: 3,
    keys: [
	[
	    { label: "1", sublabel: ".,'", altlabel: "?!\"",
	      ring: [".", ",", "'", "1" ],
	      altring: ["?", "!", "\"", "1"]  
	    },
	    { label: "2", sublabel: "ABC", altlabel: "-()",
	      ring: ["a", "b", "c", "2", "\u00e4", "\u00e6", "\u00e5", 
		     "\u00e0", "\u00e1", "\u00e2", "\u00e3", "\u00e7"],
	      shiftring: ["A", "B", "C", "2", "\u00c4", "\u00c6", "\u00c5", 
			  "\u00c0", "\u00c1", "\u00c2", "\u00c3", "\u00c7" ],
	      altring: ["-", "(", ")", "2" ] 
	    },
	    { label: "3", sublabel: "DEF", altlabel: "@/:",
	      ring: ["d", "e", "f", "3", "\u00e8", "\u00e9", "\u00ea", "\u00eb", "\u00f0" ],
	      shiftring: ["D", "E", "F", "3", "\u00c8", "\u00c9", "\u00ca", "\u00cb", "\u00d0" ],
	      altring: ["@", "/", ":", "3"]
	    }
	],
	[   
	    { label: "4", sublabel: "GHI", altlabel: "_+=",
	      ring: ["g", "h", "i", "4", "\u00ec", "\u00ed", "\u00ee", "\u00ef" ],
	      shiftring: ["G", "H", "I", "4", "\u00cc", "\u00cd", "\u00ce", "\u00cf" ],
	      altring: ["_", "+", "=", "4"] 
	    },
	    { label: "5", sublabel: "JKL", altlabel: "<>?",
	      ring: ["j", "k", "l", "5", "\u00a3" ],
	      shiftring: ["J", "K", "L", "5", "\u00a3" ],
	      altring: ["<", ">", "?", "5"]
	    },
	    { label: "6", sublabel: "MNO", altlabel: "{}|",
	      ring: ["m", "n", "o", "6", "\u00f6", "\u00f2", "\u00f3", "\u00f4", "\u00f5", "\u00f1" ],
	      shiftring: ["M", "N", "O", "6", "\u00d6", "\u00d2", "\u00d3", "\u00d4", "\u00d5", "\u00d1" ],
	      altring: ["{","}","|","6"] 
	    }
	],
	[   
	    { label: "7", sublabel: "PQRS", altlabel: "$\u20ac\u00a5",
	      ring: ["p", "q", "r", "s", "7", "\u00df", "$" ],
	      shiftring: ["P", "Q", "R", "S", "7", "SS", "$" ],
	      altring: ["$","\u20ac","\u00a5", "7" ]
	    },
	    { label: "8", sublabel: "TUV", altlabel: "\\~^",
	      ring: ["t", "u", "v", "8", "\u00f9", "\u00fa", "\u00fb", "\u00fc" ],
	      shiftring: ["T", "U", "V", "8", "\u00d9", "\u00da", "\u00db", "\u00dc" ],
	      altring: ["\\","~","^", "8"]
	    },
	    { label: "9", sublabel: "WXYZ", altlabel: "\u00a1\u00bf#",
	      ring: ["w", "x", "y", "z", "9", "\u00fd", "\u00fe" ],
	      shiftring: ["W", "X", "Y", "Z", "9", "\u00dd", "\u00de" ],
	      altring: ["\u00a1","\u00bf","#", "9"]
	    }
	],
	[   { label: "#@!", modifier: 2 },
	    { label: "0", sublabel: "_", altlabel: ";&%",
	      ring: [" ", "0"],
	      altring: [";","&","%", "0"]
	    },
	    { label: "shift", source: "shiftarrow_normal.png", altsource: "shiftarrow_active.png", modifier: 1 }
	],
	[
	    { label: "Done", slot: "done", width: 1.5 },
	    { label: "del", source: "backspace.png", slot: "deleteKey", autorepeat: true, width: 1.5 }
	]
    ]
};

var itu_tel_en = itu_normal_en;
var itu_url_en = itu_normal_en;
var itu_num_en = itu_normal_en;

var itu_en = {
    normal: itu_normal_en,
    tel:    itu_tel_en,
    url:    itu_url_en,
    num:    itu_num_en
};

