/* 
   Standard English QWERTY keyboard
 */

var qwerty_normal_en = {
    units: 10,
    keys: [
	[{ label: "q", shift: "Q", num: "1", alt: "!" },
	 { label: "w", shift: "W", num: "2", alt: "@" },
	 { label: "e", shift: "E", num: "3", alt: "#", 
	   opt: "e\u00e8\u00e9\u00ea\u00eb",
	   shiftopt: "E\u00c8\u00c9\u00ca\u00cb" },
	 { label: "r", shift: "R", num: "4", alt: "$" },
	 { label: "t", shift: "T", num: "5", alt: "%" },
	 { label: "y", shift: "Y", num: "6", alt: "^",
	   opt: "y\u00fd\u00ff", shiftopt: "Y\00dd" },
	 { label: "u", shift: "U", num: "7", alt: "&",
	   opt: "u\u00f9\u00fa\u00fb\u00fc",
	   shiftopt: "U\u00d9\u00da\u00db\u00dc" },
	 { label: "i", shift: "I", num: "8", alt: "*",
	   opt: "i\u00ec\u00ed\u00ee\u00ef",
	   shiftopt: "I\u00cc\u00cd\u00ce\u00cf" },
	 { label: "o", shift: "O", num: "9", alt: "(",
	   opt: "o\u00f2\u00f3\u00f4\u00f5\u00f6",
	   shiftopt: "O\u00d2\u00d3\u00d4\u00d5\u00d6" },
	 { label: "p", shift: "P", num: "0", alt: ")" } 
	],
	[{ label: "a", shift: "A", num: ".", alt: "_",
	   opt: "a\u00e0\u00e1\u00e2\u00e3\u00e4\u00e5\u00e6",
	   shiftopt: "a\u00c0\u00c1\u00c2\u00c3\u00c4\u00c5\u00c6" },
	 { label: "s", shift: "S", num: ",", alt: "~", opt: "s\u00df" },
	 { label: "d", shift: "D", num: "?", alt: "`" },
	 { label: "f", shift: "F", num: "!", alt: "\"" },
	 { label: "g", shift: "G", num: "'", alt: "<" },
	 { label: "h", shift: "H", num: "-", alt: ">" },
	 { label: "j", shift: "J", num: "/", alt: "?" },
	 { label: "k", shift: "K", num: "(", alt: "," },
	 { label: "l", shift: "L", num: ")", alt: "." },
	 { label: "\u00e4", shift: "\u00c4", num: "#", alt: "." },
	],
	[{ label: "shift", modifier: 1,
	   source: "shiftarrow_normal.png", altsource: "shiftarrow_active.png" },
	 { label: "z", shift: "Z", num: ":" },
	 { label: "x", shift: "X", num: ";" },
	 { label: "c", shift: "C", num: "\u20ac", opt: "c\u00e7", shiftopt:"C\u00c7"},
	 { label: "v", shift: "V", num: "&" },
	 { label: "b", shift: "B", num: "%" },
	 { label: "n", shift: "N", num: "\"", opt:"n\u00f1", shiftopt:"N\u00d1" },
	 { label: "m", shift: "M", num: "+" },
	 { label: "\u00f6", shift: "\u00d6", num: "=" },
	 { label: "del", source: "backspace_normal.png",
	   slot: "deleteKey", autorepeat: true } 
	],
	[{ label: "sym", modifier: 2, source: "sym_normal.png", 
	   altsource: "sym_active.png", width: 1.5 }, 
	 { label: "pencil", modifier: 3, source: "pencil_normal.png",
	   altsource: "pencil_active.png", width: 1.5 },
	 { label: " ", source: "cheeky_space.png", width: 3.5 },
	 { label: ".", shift: ".", num: "<", alt: "." },
	 { label: "\u00e5", shift: "\u00c5", num: ">", alt: "." },
	 { label: "Done", source: "cheeky_return.png", width: 1.5, slot: "done" }]
    ]
};

var qwerty_en = {
    normal: qwerty_normal_en,
};
