/* 
   Create a QWERTY-style keyboard programtically
*/

Qt.include("itu_en.js");
Qt.include("qwerty_en.js");

var keyboard;     // The hosting container.  Set at creation time
var popupBox;
var optBox;
var componentDict = {};

var keyboards = {
    'en' : [ qwerty_en, qwerty_en ]
//    'en' : [ itu_en, qwerty_en ]
};

function makeComponent(name) {
    var component;

    if (name in componentDict) {
	component = componentDict[name];
    } 
    else {
	component = Qt.createComponent(name+".qml");
	if (component.status != Component.Ready) {
	    console.log("Error creating " + name + ".qml component");
	    console.log(component.errorString());
	    throw "InitComponentError";
	}
	componentDict[name] = component;
    }

    var obj = component.createObject(keyboard);
    if (obj == null) {
	console.log("Error creating object of type " + name);
	console.log(component.errorString());
	throw "CreationError";
    }
    return obj;
}


function createKey(item, x, y, width, height) {
    var obj;
    if (item.optsource2) {
	obj = makeComponent("MagicShift");
	obj.source = item.source;
	obj.altsource = item.altsource;
	obj.optsource1 = item.optsource1;
	obj.optsource2 = item.optsource2;
	obj.pressed.connect(magicShiftPress);
    }
    else if (item.magicmodifier) {
	obj = makeComponent("MagicModifier");
	obj.source = item.source;
	obj.altsource = item.altsource;
	obj.pressed.connect(magicModifierPress);
    }
    else if (item.modifier) {
	obj = makeComponent("ModifierKey");
	obj.targetModifierState = item.modifier;
	obj.keyvalue = item.label;
	if (item.source) {
	    obj.source = item.source;
	    obj.altsource = item.altsource;
	}
	obj.pressed.connect(modifierKeyPress);
	obj.released.connect(modifierKeyRelease);

    }
    else if (item.source || item.slot) {
	obj = makeComponent("SpecialKey");
	if (item.source)
	    obj.source = item.source;
	if (item.altsource)
	    obj.altsource = item.altsource;
	obj.keyvalue = item.label;
	if (item.slot) 
	    obj.slot = item.slot;
	obj.pressed.connect(specialKeyPress);
	if (item.autorepeat) {
	    obj.autorepeat = item.autorepeat;
	    obj.repeat.connect(specialKeyRepeat);
	}
    }
    else if (item.ring) {
	obj = makeComponent("ITUKey");
	if (item.label) obj.label = item.label;
	if (item.sublabel) obj.sublabel = item.sublabel;
	if (item.altlabel) obj.altlabel = item.altlabel;
	if (item.ring) {
	    for (var i = 0 ; i < item.ring.length ; i++) 
		obj.ring.append({"value":item.ring[i]});
	}
	if (item.shiftring) {
	    for (var i = 0 ; i < item.shiftring.length ; i++) 
		obj.shiftring.append({"value":item.shiftring[i]});
	}
	if (item.altring) {
	    for (var i = 0 ; i < item.altring.length ; i++) 
		obj.altring.append({"value":item.altring[i]});
	}
	obj.released.connect(ringKeyRelease);
    }
    else {
	obj = makeComponent("Key");
	obj.keyvalue = item.label;
	if (item.shift) obj.shiftvalue = item.shift;
	if (item.num) obj.numvalue = item.num;
	if (item.alt) obj.altvalue = item.alt;
	if (item.opt) obj.opt = item.opt;
	if (item.shiftopt) obj.shiftopt = item.shiftopt;
	obj.released.connect(normalKeyRelease);
    }

    if (obj) {
	obj.x = x;
	obj.y = y;
	obj.width = width;
	obj.height = height;
        if (item.bgcolor) obj.bgcolor = item.bgcolor;
    }
    return obj;
}


/* 
   Create a keyboard, based on language model, orientation, and the type of text entry
 */

var allObjects = [];

function clearKeyboard()
{
    for (var i = 0 ; i < allObjects.length ; i++)
	allObjects[i].destroy();
    allObjects = [];
}

function createKeyboard(pid, lang, portrait, type, doneHeight) {
    keyboard = pid;

    clearKeyboard();

    /* Select the keyboard */
    var kset = keyboards[(lang in keyboards ? lang : 'en')][portrait ? 0 : 1];
    var kbd = kset[type in kset ? type : 'normal'];  // Default to normal
    var keys = kbd.keys;

    var y = 0;

    // Set up the done button
    if ('donebar' in kbd) {
	var donebar = kbd.donebar;
	var obj = makeComponent("SpecialKey");
	obj.width = donebar.width;
	obj.height = donebar.height;
	obj.x = (keyboard.width - donebar.width)/2;
	obj.y = 0;
	obj.source = donebar.source;
	obj.slot = "done";
	obj.pressed.connect(specialKeyPress);
	allObjects.push(obj);
	y += donebar.height;
    }

    var keyHeight = Math.floor((keyboard.height-y) / keys.length);
    var keyWidth = Math.floor((keyboard.width) / kbd.units);

    for (var row=0 ; row < keys.length ; row++) {
        var x = 0;
	var col;
	var itemUnits = 0;
	var keyRow = keys[row];
	var firstNonLeftUnit = 0;
	var firstRightUnit = keyRow.length;
	
	for (var col=0 ; col < keyRow.length ; col++ ) {
	    var item = keyRow[col];
	    itemUnits += (item.width ? item.width : 1 );
	    if ("align" in item) {
		if (item.align == "left") firstNonLeftUnit = col+1;
		if (item.align == "right" && firstRightUnit > col)
		    firstRightUnit = col;
	    }
	}

	var extraSpace = (kbd.units - itemUnits) * keyWidth / 2;  // Center items nicely
	x = 0;
	for (var col=0 ; col < keyRow.length ; col++ ) {
	    if (col == firstNonLeftUnit ) x += extraSpace;
	    if (col == firstRightUnit)    x += extraSpace;
	    var item = keyRow[col];
	    var itemWidth = item.width ? item.width * keyWidth : keyWidth;
	    var keyobj = createKey( item, x, y, itemWidth, keyHeight );
	    if (keyobj) allObjects.push(keyobj);
	    x += itemWidth;
	}
	y += keyHeight;
    }

    popupBox = makeComponent("Popup");
    popupBox.opacity = 0;
    popupBox.x = keyboard.width;
    popupBox.optTimer.triggered.connect(optTimeout);

    optBox = makeComponent("OptionPopup");
    optBox.opacity = 0;
    optBox.x = keyboard.width;
    optBox.fired.connect(optFired);
}


function normalKeyRelease(item, isSlide)
{
    // Only accept clean releases
    if (isSlide)
	return;

    keyboard.insertKey(item.getKeyValue());
}

var lastPrepareItem;

function ringKeyRelease(item, isSlide)
{
    // Only accept clean releases
    if (isSlide)
	return;

    if (lastPrepareItem != item) {
	keyboard.commitKey();
	keyboard.ringindex = 0;
    }
    keyboard.prepareKey(item.getKeyValue(keyboard.ringindex));
    lastPrepareItem = item;
    keyboard.commitTimer.restart();
    keyboard.ringindex += 1;
}

function modifierKeyPress(item, isSlide)
{
    if (isSlide)
	return;

    if (keyboard.modifierState != 0 && keyboard.modifierState == item.targetModifierState)
	keyboard.modifierState = 0;  // Reset
    else
	keyboard.modifierState = item.targetModifierState;
}

function magicModifierPress(item, isSlide)
{
    if (isSlide)
	return;

    if (keyboard.modifierState > 1)
	keyboard.modifierState = 0;  // Reset
    else
	keyboard.modifierState = 2;
}

function modifierKeyRelease(item, isSlide)
{
    // ### Change the logic so a single modifier key tap locks the modifier on or off
}

function magicShiftPress(item, isSlide)
{
    if (isSlide)
	return;

    if (keyboard.modifierState == 0) {
	keyboard.modifierState = 1;
    } else if (keyboard.modifierState == 1) {
	keyboard.modifierState = 0;
    } else if (keyboard.modifierState == 2) {
	keyboard.modifierState = 3;
    } else if (keyboard.modifierState == 3) {
	keyboard.modifierState = 2;
    }
}

function specialKeyPress(item, isSlide)
{
    if (isSlide)
	return;

    if (item.slot)
	keyboard[item.slot]();
    else
	keyboard.insertKey(item.keyvalue);
}

function specialKeyRepeat(item)
{
    if (item.slot)
	keyboard[item.slot]();
    else
	keyboard.insertKey(item.keyvalue);
}

/*
 * Option and popup box handling
 */

function activateOptBox(item, data)
{
    optBox.current = item.getKeyValue();
    optBox.setText(data);
    var x = (item.x + item.width / 2) - optBox.width / 2;
    if (x < 0)	x = 0;
    if ((x + optBox.width) > keyboard.width) 
	x = keyboard.width - optBox.width;
    optBox.x = x;
    optBox.y = item.y - optBox.height + 12;
    optBox.cx = (item.x + item.width / 2) - x;
    optBox.opacity = 1;
}

function optFired(text)
{
    optBox.x = keyboard.width;
    optBox.opacity = 0;
    keyboard.insertKey(text);
}

function optTimeout()
{
    if (popupBox.activeItem) {
	var s = popupBox.activeItem.getOptValue();
	if (s.length) {
            activateOptBox(popupBox.activeItem, s);

	    // Hide the popup box
	    popupBox.opacity = 0;
	    popupBox.x = keyboard.width;
	    popupBox.activeItem = null;
	}
    }
}


function activatePopup(item)
{
    if (item && typeof(item.getKeyValue) != "undefined") {
	popupBox.text = item.getKeyValue();
	popupBox.x = (item.x + item.width / 2) - popupBox.width / 2;
	popupBox.y = item.y - popupBox.height + 12;
	popupBox.opacity = 1;
	popupBox.activeItem = item;
	popupBox.optTimer.start();
    }
}

function deactivatePopup(item)
{
    if (popupBox.activeItem == item) {
	popupBox.opacity = 0;
	popupBox.x = keyboard.width;
	popupBox.activeItem = null;
	popupBox.optTimer.stop();
    }
}

/*
 * Common touch and/or mouse handling routine
 */

function handleTap(old, x, y, pressed)
{
    if (!pressed) {   // Key release
	if (old) {
	    old.presscount -= 1;
	    if (old.presscount == 0) {
		if (optBox.opacity == 0 && popupBox.activeItem == old)
		    old.released(old,false);
                deactivatePopup(old);
	    }
	}
    }
    else {            // Key Press
	var item = keyboard.childAt(x,y);
	if (item == old || item == popupBox || item == optBox )
	    return old;  // The same item is selected

	if (optBox.opacity) {
	    optBox.opacity = 0;
	    optBox.x = keyboard.width;
	}

	var isSlide = false;
	if (old) {  // We're sliding from one item to another
	    isSlide = true;
	    old.presscount -= 1;
	    if (old.presscount == 0) {
		old.released(old, true);
		deactivatePopup(old);
	    }
	}
	if (item && typeof(item.presscount) != "undefined") {
	    if (!isSlide || item.acceptSlide) {
		item.presscount += 1;
		if (item.presscount == 1) {
		    if (popupBox.opacity == 1)  // Pre-existing
			popupBox.activeItem.released(popupBox.activeItem,isSlide);
		    activatePopup(item);
		    item.pressed(item, isSlide);
		    if (item.autorepeat) {
			// myTimer.interval = 500
			// myTimer.start()
		    }
		}
		return item;
	    }
	}
    }

    return null;    // No item should be selected
}

/*
 * Mouse handling is only necessary for desktop systems.
 */

var lastMouseItem;   // Track the last item mushed down

function handleMouse(x, y, pressed)
{
    lastMouseItem = handleTap( lastMouseItem, x, y, pressed );
}

/*
 * Touch event handling.
 */

var touchmap = {}    // Map touch id to item mushed down

function handleTouch(touches)
{
    for (var i = 0 ; i < touches.length ; i++ ) {
        var t = touches[i];
	var old  = touchmap[t.id];
	var item = handleTap(old, t.pos.x, t.pos.y, !(t.state & TouchPoint.Released));
	if ( item != old ) {
	    if (old) delete touchmap[t.id];
	    if (item) touchmap[t.id] = item; 
	}
    }
}
