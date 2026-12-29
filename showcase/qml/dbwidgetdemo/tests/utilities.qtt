//Constants
var animationTime = 500;

//Goes back from the current view.
function goBack() {
    var iconList = findWidget("qmltype", "ToolIcon" );
    verify(iconList.length == 1);
    select(iconList[0]);
}

//Waits for stack.
function waitForStack() {
    expect(function() { return !getProperty(testcase.pageStack, "busy"); }, 3000, 20);
}

//Closes application
function close() {
    	var screen = getGeometry(findWidget("qmltype", "Compositor"));
    	swipe(screen);
}

//Locks screen. Generates Escape button press action. 
function lock() {
	close();
	keyClick(Qt.Key_Escape);
}

//Unlocks screenlock. Swipes screen from left to right.
function unlock() {
    var lock = getGeometry(findWidget( "qmlid", "lockscreen"));
    swipe(lock);
}

//Swipes screen from left to right.
function swipe(win) {
    mousePress(win.left() +16, win.y() + 0.5*win.height());
    wait(100);
    mouseMove(win.left() +100, win.y() + 0.5*win.height());
    wait(100);
    mouseMove(win.left() +200, win.y() + 0.5*win.height());
    wait(100);
    mouseMove(win.left() +300, win.y() + 0.5*win.height());
    wait(100);
    mouseRelease(win.left() +300, win.y() + 0.5*win.height());
    wait(600);
}

//Flicks the view
function flick(x1, y1, x2, y2, initWait, stepWait, steps) {
    var dx = (x2 - x1) / steps;

    var dy = (y2 - y1) / steps;

    beginQueuedEvents();
    mousePress(x1, y1);
    wait(initWait);
    for (var i=1; i<steps; i++) {
        mouseMove(x1 + dx*i, y1 + dy*i);
        wait(stepWait);
    }
    mouseRelease(x2, y2);
    execQueuedEvents();
}

//Pulls screen down
function pullScreenDown() {
    var compositor = findWidget("qmltype", "Compositor");
    var geo = getGeometry(compositor);
    var center = geo.center();
    flick(center.x(), center.y()+170, center.x(), center.y()-250, 100, 50, 6);
    wait(animationTime);
};

//Finds the Lable with the given name
function findLabel(name) {
	var labelList = findWidget("qmltype", "Label");
	verify(labelList.length == 8);
    	for (var i = 0; i < labelList.length; i++) {
		if (getProperty(labelList[i], "text").toString() == name) {
			return labelList[i];
		}
	}
	verify(false, "Label with name: " + name + " is not found!!!");
	return 0;
};
