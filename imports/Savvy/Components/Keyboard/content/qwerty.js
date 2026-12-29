/* 
   Create a QWERTY-style keyboard programtically
*/

Qt.include("common.js");


/*
   Basic keyboard
 */
var keyUnits = 10;  // By default we fit 10 keys across

var keys = [
    [{ label: "q", num: "1", alt: "!" },
     { label: "w", num: "2", alt: "@" },
     { label: "e", num: "3", alt: "#" },
     { label: "r", num: "4", alt: "$" },
     { label: "t", num: "5", alt: "%" },
     { label: "y", num: "6", alt: "^" },
     { label: "u", num: "7", alt: "&" },
     { label: "i", num: "8", alt: "*" },
     { label: "o", num: "9", alt: "(" },
     { label: "p", num: "0", alt: ")" } 
    ],
    [{ label: "a", num: "-", alt: "_" },
     { label: "s", num: "/", alt: "~" },
     { label: "d", num: ":", alt: "`" },
     { label: "f", num: ";", alt: "\"" },
     { label: "g", num: "+", alt: "<" },
     { label: "h", num: "=", alt: ">" },
     { label: "j", num: "?", alt: "?" },
     { label: "k", num: ",", alt: "," },
     { label: "l", num: ".", alt: "." }
    ],
    [{ label: "shift", modifier: 1, width: 1.5,
       source: "shiftarrow_normal.png", altsource: "shiftarrow_active.png" },
     { label: "z", num: "{" },
     { label: "x", num: "}" },
     { label: "c", num: "[" },
     { label: "v", num: "|" },
     { label: "b", num: "]" },
     { label: "n", num: "\\" },
     { label: "m", num: "'" },
     { label: "del", source: "backspace.png", width: 1.5, 
       slot: "deleteKey", autorepeat: true } 
    ],
    [{ label: "123", modifier: 2, width: 2.0 }, 
     { label: "#@!", modifier: 3, width: 1.5 },
     { label: " ", source: "space.png", width: 4.0 }, 
     { label: "Done", width: 2.5, slot: "done" }]
];

