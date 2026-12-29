/*******************************************************************************
**
** Copyright © 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
** Contact:  Nokia Corporation (qt-info@nokia.com)
**
** This file is part of Qt Quick components
**
** This software, including documentation, is protected by copyright controlled
** by Nokia Corporation.  All rights reserved.  Copying, including reproducing,
** storing, adapting or translating, any or all of this material requires prior
** written consent of Nokia Corporation.  This material also contains
** confidential information which may not be disclosed to others without the
** prior written consent of Nokia.
**
*******************************************************************************/

import QtQuick 2.0
import QtQuickComponents.Mt 1.0
import "private/PageStack.js" as JSArray

/*!
    \qmlclass PageStack
    \inherits Item
    \inqmlmodule QtQuickComponents.Mt 1.0
    \ingroup navigation
    \brief PageStack is the central component for building page-centric applications
    \since QtQuickComponents.Mt 1.0

    PageStack implements a stack-based navigation model for an application.
    A stack-based navigation model means that "pages" (discrete views of information)
    are pushed onto a stack as the user navigates
    deeper into the application page hierarchy. Similarily, the user can return back to
    previous pages at a later point, which from a stack point of view means popping pages from the
    top of the stack and re-activating them (make them visible on screen).

    Pages can - but do not have to - use \l{Page} as the root item.
    \l{Page} defines a contract for how the page and the page stack works together.
    Namely the page can be notified when it becomes active or inactive
    through the \l{Page::status} {Page.status} property. Status will be
    \c PageStatus.Activating when a
    page is transitioning into being the current page on screen, and \c PageStatus.Active
    once the transition stops. When it leaves the screen, it will be
    \c PageStatus.Deactivating, and then \c PageStatus.Deactive. When the page is
    deactive, it will be hidden.

    \section1 Using PageStack in an Application
    Using the PageStack in the application is typically a simple matter of adding
    the PageStack as a child to the applications top-level \l{http://doc.qt.nokia.com/latest/qml-item.html} {Item} (like in
    \l{ApplicationWindow}, where one is present already). The stack is usually
    anchored to the edges of the screen, except at the top or bottom where it might
    be anchored to a status bar, or some other similar UI component.
    The stack can then be used by invoking its navigation methods. The first page
    to show in the PageStack is commonly loaded by calling push() in
    the \c Component.onCompleted signal.

    \section1 Basic Navigation
    There are three primary navigation operations in PageStack: push(), pop() and
    replace (you can replace by specifying argument \c replace to push()).
    These correspond to classic stack operations where "push" adds a page to the
    top of a stack, "pop" removes the top page from the stack, and "replace" is like a
    pop followed by a push in that it replaces the topmost page on the stack with
    a new page (but the applied transtition might be different). The topmost page
    in the stack corresponds to the one that is \l{PageStack::currentPage} {current},
    i.e. the one that is visible on
    screen. That means that "push" is the logical equivalent of navigating forward or
    deeper into the application, "pop" is the equivalent of navigation back and
    "replace" is the equivalent of replacing the current page with a different page.

    Sometimes it is necessary to go back more than a single step in the stack, e.g.
    to return to a "main" page or some kind of section page in the application.
    For this use case, pop() can be provided with a page to pop to. This is called
    an "unwind" operation as the stack gets unwound to the specified page. If the
    page is not found then the stack unwinds until there is only a single page in
    the stack, which becomes the current page. To explicitly unwind to the bottom
    of the stack it is recommended to use \l{pop()} {pop(null)}, though technically any
    non-existant page will do.

    Given the stack [A, B, C]:

    \list
    \o \l{push()}{push(D)} => [A, B, C, D] - "push" transition animation between C and D
    \o pop() => [A, B] - "pop" transition animation between C and B
    \o \l{push()}{push(D, replace)} => [A, B, D] - "replace" transition between C and D
    \o \l{pop()}{pop(A)} => [A] - "pop" transition between C and A
    \endlist

    Note that when the stack is empty, a push() will not perform a
    transition animation because there is nothing to transition from (which will
    typically happend during application start-up). A pop() on a stack with
    depth 1 or 0 is a no-operation. If removing all pages from the stack is
    needed, a separate function clear() is available.

    Calling push() returns the page that was pushed onto the stack.
    Calling pop() returns the page that was popped off the stack. When pop() is
    called in an unwind operation the top-most page (the first page that was
    popped, which will also be the one transitioning out) is returned.

    \section1 Deep Linking
    Deep linking means launching an application into a particular state. For example
    a Newspaper application could be launched into showing a particular article,
    bypassing the front page (and possible a section page) that would normally have
    to be navigated through to get to the article in question. In terms of page
    stacks deep linking means the ability to modify the state of the stack so that
    you e.g. push a set of pages to the top of the stack, or that you completely reset
    the stack to a given state.

    The API for deep linking in PageStack is the same as for basic navigation. If
    you push an array instead of a single page then all the pages in that array will
    be pushed onto the stack. The transition animation, however, will be conducted as
    if only the last page in the array was pushed onto the stack. The normal semantics
    of push() apply for deep linking, meaning that push() adds whatever you push onto
    the stack. Note also that only the last item in the array will actually be loaded
    (in case of a \l{http://doc.qt.nokia.com/latest/qml-url.html}{URL} or \l{http://doc.qt.nokia.com/latest/qml-component.html}{Component}).
    The rest will be lazy loaded as needed when entering
    the screen upon subsequent calls to pop().

    This gives us the following result, given the stack [A, B, C]:

    \list
    \o \l{push()}{push([D, E, F])} => [A, B, C, D, E, F] - "push" transition animation between C and F
    \o \l{push()}{push([D, E, F], replace)} => [A, B, D, E, F] - "replace" transition animation between C and F
    \o clear(); \l{push()}{push([D, E, F])} => [D, E, F] - no transition animation (since the stack was empty)
    \endlist

    \section1 Declaring Pages
    Pages can be declared as either \l{http://doc.qt.nokia.com/latest/qml-url.html}{URLs}, \l{http://doc.qt.nokia.com/latest/qml-item.html}{Items},
    \l{http://doc.qt.nokia.com/latest/qml-component.html}{Components}, a java script object (on
    the format \c{{"page" : yourPage, "properties" : someProperties})}, or an array containing any
    combination of these. If inline pages/items are used, then the page gets re-parented into an internal
    container in the page stack when the page is pushed. When the page is popped again, it gets
    re-parented back to its original owner. When a page is declared
    as a component, the actual page will be created as a page from that component. This
    happens automatically when the page is pushed onto the stack and the page stack takes
    ownership of that page. When the page is popped off the stack, this page is also
    automatically destroyed. The component that declared the page, by contrast, remains in the
    ownership of the application and is not destroyed by the page stack.

    Regardless how you declare you page(s), you push it onto the stack as follows:

    \code
    pageStack.push(yourPage);
    \endcode

    In the case when a page is pushed, the page itself would be the return value for the push() call.
    In the case of a URL or Component, the return value would be the QML
    item (the instance) that was created.  You can also give a second argument to push() with
    a map of properties. These properties will be copied into the page at the
    time the page is loaded (normally upon push). This works e.g. as follows:

    \code
    pageStack.push(examplePage, { fgcolor: "red", bgcolor: "blue" });
    \endcode

    This would push the examplePage onto the stack and set the specified properties in the
    page upon creation.

    Note that if a page is declared in an item that is destroyed - even if a component
    was used from which a page instance was created - then that page also gets destroyed.
    This follows normal Qt parent-child destruction rules but sometimes comes as a suprise
    for developers. In practice this means that e.g. if you declare a page B as a child of
    page A and then do a replace from page A to page B, then page B will be destroyed when
    page A was destroyed (as it was popped off the stack) and the application will effectively
    be switching to a page that has been destroyed.

    \section1 Lifecycle
    The page lifecycle goes from instantiation to inactive, activating, active, deactivating,
    inactive, and when no longer needed, destruction.
    It can move any number of times between inactive and active. When a page is activated,
    it's visible on the screen and is considered to be the current item. A page
    in a page stack that is not visible is not activated, even if the page is currently the
    top-most page in the stack. When the stack becomes visible the page that is top-most gets
    activated. Likewise if the page stack is then hidden the top-most page would be deactivated.
    Popping the page off the top of the stack at this point would not result in further
    deactivation since the page is not active.

    There is a \l{Page::status}{status} property that tracks the lifecycle. The value of status is
    an enumeration with values \c PageStatus.Inactive, \c PageStatus.Activating, \c PageStatus.Active
    and \c PageStatus.Deactivating. Combined with the normal \c Component.onComplete and
    \c Component.onDestruction signals the entire lifecycle is thus:

    \list
    \o Created: Component.onCompleted()
    \o Activating: onStatusChanged (status is PageStatus.Activating)
    \o Acivated: onStatusChanged (status is PageStatus.Active)
    \o Deactivating: onStatusChanged (status is PageStatus.Deactivating)
    \o Deactivated: onStatusChanged (status is PageStatus.Inactive)
    \o Destruction: Component.onDestruction()
    \endlist

    \section1 Finding Pages
    Sometimes it is necessary to search for a page, e.g. in order to unwind the stack to
    a page to which the application does not have a reference. This is facilitated using a
    function find() in the page stack. The find() function takes a callback function as its
    only argument. The callback gets invoked for each page in the stack (starting at the top).
    If the callback returns true then it signals that a match has been found and the find()
    function returns that page. If the callback fails to return true (i.e. no match is found)
    then find() returns \c null.

    The code below searches for a page in the stack that has a name "foo" and then unwinds to
    that page. Note that since find() returns null if no page is found and since pop unwinds to
    the bottom of the stack if null is given as the target page, the code works well even in the
    case that no matching page was found.

    \code
    pageStack.pop(pageStack.find(function(page) {
        return page.name == "foo";
    }));
    \endcode

    You can also get to a page in the page stack using get(index). You should use
    this function if your page depends on another page in the stack, as the function will
    ensure that the page at the given index gets loaded before it is returned. Trying to
    otherwise create dependenies between pages by passing id-s through properties upon push
    will fail when the application is told to save/retore its own state. You can use get()
    like this:

    \code
    previousPage = pageStack.get(myPage.pageStackIndex - 1));
    \endcode

    \section1 Transitions
    A transition animation is performed as the application transitions from one
    page to another. Which animations to use is specified in a QML object assigned
    to \l {PageStack::animations}{animations}, but can also be overridden per page (the
    page must then have a \a animations property).
    The assigned object must contain a set of properties, one for each animation that should
    be used. PageStack will first search for the requested animation inside
    \l{Page::animations}{page.animations}, and then \l{PageStack::animations}{pageStack.animations}.
    The animation itself is actually performed on the container that contains the page, and not the
    page. This means that e.g \a Page.x and \a Page.y will not change (Alltough it is technically
    possible to modify such properties from within the animations). The geometry of the container
    is by default set to fill the page stack, but applied animations can change any such properties.
    The name convention for the animations are:

    \list
    \o property Component pushEnterContentAnimation
    \o property Component pushExitContentAnimation
    \o property Component popEnterContentAnimation
    \o property Component popExitContentAnimation
    \o property Component pushEnterReplaceContentAnimation
    \o property Component pushExitReplaceContentAnimation
    \o property Component landscapeContentAnimation
    \o property Component portraitContentAnimation
    \o property Component pushEnterToolBarAnimation
    \o property Component pushExitToolBarAnimation
    \o property Component popEnterToolBarAnimation
    \o property Component popExitToolBarAnimation
    \o property Component showToolBarAnimation
    \o property Component hideToolBarAnimation
    \o property Component pushEnterReplaceToolBarAnimation
    \o property Component pushExitReplaceToolBarAnimation
    \o property Component popEnterReplaceToolBarAnimation
    \o property Component popExitReplaceToolBarAnimation.
    \endlist

    A simple fade-in animation for the page could be defined as:

    \code
    property Component pushEnterContentAnimation: PropertyAnimation {
        property: "opacity"
        from: 0
        to: 1
    }
    \endcode

    A more complex animation could be:

    \code
    property Component pushEnterContentAnimation: SequentialAnimation {
        property Item container
        ScriptAction { script: container.z = 10 }
        PropertyAnimation {
            target: container
            property: container.pageY
            from: container.toPageY(-container.page.height)
            to: container.toPageY(0)
            easing.type: Easing.InExpo
            duration: 300
        }
    }
    \endcode

    In this case, since we need to access the page that is inside the container, and also
    since the assigned animation (\l {http://doc.qt.nokia.com/latest/qml-sequentialanimation.html}{SequentialAnimation})
    does not contain a "\c {target}" property, we explicitly need to add
    "\c{property Item container}". PageStack will assign the target container to this property
    when the animation starts.

    The followind API is available from within the \a container property:
    \list
    \o \c{property Item item}: The item inside the container. Depending on the
        animation, it could be the page itself, or the toolbar.
    \o \c{property Item page}: The page that owns the item.
    \o \c{property Item pageStack}: The PageStack the page is in.
    \o \c{property string pageX}: One should use this as \a property instead of \c "x"
        for animations that should look the same regardless of the current container orientation.
        By using this property you say that the animation should move alone the x-axis of the
        page, rather than the x-axis of the container (the x-axis of the page will be rotated
        compared to the x-axis of the container when the page is in landscape mode).
        It maps to either \c "x" or \c "y", depending on the orientation of the container.
    \o \c{property string pageY}: One should use this as \a property instead of \c "y"
        for animations that should look the same regardless of the current container orientation.
        By using this property you say that the animation should move alone the y-axis of the
        page, rather than the y-axis of the container (the y-axis of the page will be rotated
        compared to the y-axis of the container when the page is in landscape mode.)
        It maps to either \c "y" or \c "x", depending on the orientation of the container.
    \o \c{function toPageX(x)}: One should use this instead of \c x directly for animations
        that should look the same regardless of the current container orientation. It performs
        the necessary conversions when the container is in landscape mode.
    \o \c{function toPageY(y)}: One should use this instead of \c y directly for animations
        that should look the same regardless of the current container orientation. It performs
        the necessary conversions when the page is in landscape mode
    \o \c{immediate}: This property is \c true if the animation is told to complete immediatly.
    \endlist

    \section1 Toolbar
    The page stack will also handle a page' \l{ToolBar}{toolbar}. As a page is pushed
    and popped, it will reparent the page' toolbar
    inside a container and apply animations on it. If the popped page has
    the same toolbar instance as the page pushed, the animation is still applied, but
    told to complete immediatly. If you push an item on the stack that is not a
    page, you can still include a toolbar as long as the item has a \c{property Item toolBar}
    set.

    \section1 Advanced Usage
    If deep linking is used, you will sometimes need to push several pages onto
    the stack in one go. If so, you should do this by pushing them as an array
    to skip loading pages that is not immediatly going to be frontmost on the
    screen. You can do this as follows:

   \code
   pageStack.push([
       { page: pageOne, properties: { one: 1 } },
       { page: Qt.resolvedUrl("two.qml"), properties: { two: 2 }},
       pageThree
   ]);
   \endcode

   The code above pushes three pages: \c pageOne (e.g a Page or a Component) with a
   property \c one with value \c 1, a page loaded from the file \c "two.qml" with a property \c "two"
   with value \c 2, and finally pageThree. Only pageThree
   will actually be loaded after the call and shown on the screen. The rest will be loaded
   when needed, which happends when the stack is popped.
*/

Item {
    id: root

    /*! The number of pages currently pushed onto the stack. Read-only. */
    property int depth: 0

    /*! The currently top-most page in the stack. Read-only. */
    property Item currentPage: null
    onCurrentPageChanged: {
        if (currentPage && typeof currentPage.__updateOrientationLock === "function")
            currentPage.__updateOrientationLock()
    }

    /*! True if there is an ongoing transition. Read-only. */
    property bool busy: _ongoingTransitionCount > 0

    /*! If true, blocks user input for all pages. Set to true by default when the
    page stack is performing a transition. */
    property bool blockUserInput: busy

    /*! This can be set to append a set of property values to all
        pages pushed onto the stack (in addition to properties that are
        specified upon push()). Example: globalProperties: { "color" : "red" } */
    property variant globalProperties

    /*! A PageStack can only assign a PageStatus to a Page that is within its own \a statusLimit.
        E.g. if \a statusLimit equals \c PageStatus.Activating, a Page can at most be \c PageStatus.Activating,
        \c PageStatus.Deactivating or \c PageStatus.Inactive. This is to ensure that a PageStack inside
        a Page or Tab cannot have active pages when itself is not currently the active page. */
    property int statusLimit: PageStatus.Active

    /*! The animations to use for page transitions. Note that individual animations
        can be overidden per page.
        \sa {Page::animations}{Page.animations} */
    property QtObject animations

    /*! Pushes an Page onto the stack. \a page can be an array of objects, a Component,
        an Item, a URL, a URL string, or an object. Optionally, you can specify \a properties
        as a list of QML properties that should be assigned to the page (which is expecially useful
        if the page stack creates the page, as the properties then will be set upon creation). Set \a immediate
        to skip animations. Set \a replace to replace the current page on the stack.
        Examples:
        \list
        \o pageStack.push(Qt.resolvedUrl("MyPage.qml"))
        \o pageStack.push(myComponent, {"color" : "red"})
        \o pageStack.push(myItem, {"color" : "red"})
        \o pageStack.push([firstItem, secondItem])
        \o pageStack.push([{"page" : url1}, {"page" : myItem}])
       \o pageStack.push({"page" : Qt.resolvedUrl("MyPage.qml"), "properties" : {"color" : "red"}})
        \endlist
    */
    function push(page, properties, immediate, replace) {
        immediate = (immediate || JSArray.pageStack.length === 0)
        var outElement = replace ? JSArray.pop() : JSArray.current()
        if (page instanceof Array) {
            if (replace)
                _popTopmostElements(page.length-1)
            for (var i=0; i<page.length; ++i)
                JSArray.push({"page" : page[i], "properties" : properties, "loaded" : false, "index" : depth});
        } else {
            // Create, and push, a new javascript object, called "element", onto the stack.
            // This element contains all the information necessary to construct the page, and
            // will, after loaded, also contain one or more PageContainers used for animating
            // the different parts of the page (e.g page contents and toolbar):
            JSArray.push({"page" : page, "properties" : properties, "loaded" : false, "index" : depth})
        }
        _animateElements(JSArray.current(), outElement, true, immediate, replace)
        return currentPage
    }

    /*! Pops one page off the stack. If \a page is specified, all pages down to
        \a page are popped off. if \a page is null, all pages down to the first
        page are popped. Set \a immidiate to skip transitions. */
    function pop(page, immediate) {
        if (depth <= 1)
            return null
        if (page === currentPage)
            return
        var outElement = JSArray.pop()
        _animateElements(_popToElement(page), outElement, false, immediate, false)
        return outElement.pageContainer.page;
    }

    /*! Remove all pages from the stack. No animations will be applied. */
    function clear() {
        _popTopmostElements(depth)
    }

    /*! Search for a specific page inside the stack. \a func will
        be called for each page in the stack (with the page as argument)
        until the function returns true. Return value will be the page found. E.g:
        find(function(page, index) { return page.isTheOne })
        Set \a onlySearchLoadedPages to \c true to not load pages that are
        not loaded into memory */
    function find(func, onlySearchLoadedPages) {
        for (var i=depth-1; i>=0; --i) {
            var element = JSArray.pageStack[i];
            if (onlySearchLoadedPages !== true)
                _loadElement(element)
            var container = element.pageContainer
            if (!container || !container.page)
                continue
            if (func(container.page))
                return container.page
        }
        return null;
    }

    /*! Returns the page at position \a index in
        the page stack. If \a dontLoad is true, the
        page will not be forced to load (and \c null
        will be returned if not yet loaded) */
    function get(index, dontLoad)
    {
        if (index < 0 || index >= JSArray.pageStack.length)
            return null
        var element = JSArray.pageStack[index]
        if (dontLoad !== true) {
            _loadElement(element)
            return element.pageContainer.page
        } else if (element.pageContainer) {
            return element.pageContainer.page
        } else {
            return null
        }
    }

    /********* DEPRECATED API *********/

    /*! \deprecated Use Push() instead */
    function replace(page, properties, immediate) {
        push(page, properties, immediate, true)
    }

    /********* PRIVATE API *********/

    width: parent ? parent.width : 0
    height: parent ? parent.height : 0

    /*! \internal The orientation mode the page stack is in. The value of containerOrientationHint
        will affect the inner coordinate system of the containers that holds a page */
    property int containerOrientationHint: screen.currentOrientation === 2 || screen.currentOrientation === 8
                                           ? PageOrientation.LockLandscape : PageOrientation.LockPortrait

    // Constants:
    /*! \internal */
    property int _animationTypeEnter: 1
    /*! \internal */
    property int _animationTypeExit: 2
    /*! \internal */
    property int _animationTypeOrientation: 3

    /*! \internal */
    property int _ongoingTransitionCount: 0

    /*! \internal */
    function _loadElement(element)
    {
        // Load the page and toolbar from the element into separate
        // PageContainers, unless this has already been done. We put
        // references to those containers back into the element.
        if (element.loaded)
            return

        // Load page:
        var itemOrComponent = _getItemOrComponent(element.page)
        var pageContainer = Qt.createComponent("private/PageContainer.qml").createObject(root)
        element["pageContainer"] = pageContainer
        pageContainer.setItem(itemOrComponent, element.properties, element.index)
        // Let all containers have a reference to the root page:
        pageContainer.page = pageContainer.item
        var page = pageContainer.page

        // Support deprecated 'tools' API:
        if (page.toolBar === null && page.tools) {
            page.toolBar = Qt.createComponent("ToolBar.qml").createObject(parent)
            page.toolBar.toolsDeprecated = page.tools
            console.log("WARNING: 'Page.tools' is deprecated. Assign a ToolBar directly to 'Page.toolBar' instead!")
        }

        // Load toolbar:
        if (page.hasOwnProperty("toolBar")) {
            var toolBarContainer = Qt.createComponent("private/PageContainer.qml")
                .createObject(root, {isToolBarContainer: true})
            element["toolBarContainer"] = toolBarContainer
            toolBarContainer.setItemAsProperty(page, "toolBar", null, element.index)
            toolBarContainer.page = page
        }

        element.loaded = true
    }

    /*! \internal */
    function _popToElement(page)
    {
        // Pop from the top until we find 'page', and return the corresponding
        // element. Skip all non-loaded pages (except the first), since no one
        // has any references to such pages anyway:
        var element = JSArray.current()
        if (page !== undefined) {
            while (depth > 1 && !JSArray.current().loaded)
                JSArray.pop()
            element = JSArray.current()
            while (depth > 1 && page !== element.pageContainer.page) {
                element.pageContainer.cleanup()
                if (element.toolBarContainer)
                    element.toolBarContainer.cleanup()
                JSArray.pop()
                while (depth > 1 && !JSArray.current().loaded)
                    JSArray.pop()
                element = JSArray.current()
            }
        }
        return element
    }

    /*! \internal */
    function _popTopmostElements(count)
    {
        count = Math.min(depth, count)
        for (var i=0; i<count; ++i) {
            var element = JSArray.pop()
            if (element.pageContainer)
                element.pageContainer.cleanup();
            if (element.toolBarContainer)
                element.toolBarContainer.cleanup();
        }
    }

    /*! \internal */
    function _animateElements(inElement, outElement, push, immediate, replace)
    {
        // Animate all the containers in "outElement" out, and all containers in "inElement"
        // in. Ensure that the page in "inElement" have the correct orientation. If both
        // elements have the same toolbar, tell toolbar animations to complete immediatly:
        _loadElement(inElement)
        _applyOrientationOnElement(inElement, true)
        currentPage = inElement.pageContainer.page
        var animateToolBar = _hasDifferentToolBars(inElement, outElement)
        if (outElement)
            _animateContainers(outElement, push, _animationTypeExit, immediate, replace, animateToolBar)
        _animateContainers(inElement, push, _animationTypeEnter, immediate, replace, animateToolBar)
    }

    /*! \internal */
    function _animateContainers(element, push, animationType, immediate, replace, animateToolBar)
    {
        // Go through all containers inside element, and tell them to animate. First,
        // construct the correct animation property name from the arguments:
        var baseStr = push ? "push" : "pop"
        if (animationType === _animationTypeEnter)
            baseStr += "Enter"
        else if (animationType === _animationTypeExit)
            baseStr += "Exit"
        baseStr += replace ? "Replace" : ""
        var cleanup = (animationType === _animationTypeExit && (!push || replace)) === true

        _animate(element.pageContainer, baseStr + "ContentAnimation", animationType, immediate, cleanup)
        var toolBarContainer = element.toolBarContainer
        if (toolBarContainer) {
            if (animationType === _animationTypeEnter
                    && toolBarContainer.item
                    && toolBarContainer.item.showToolBar === false)
                _showToolBar(false, true)
            else
                _animate(toolBarContainer, baseStr + "ToolBarAnimation", animationType, (immediate || !animateToolBar), cleanup)
        }
    }

    /*! \internal */
    function _animate(container, animStr, animationType, immediate, cleanup)
    {
        // Animate one container. Check if the Page.animations contains the
        // animation. Otherwise, use the one defined in PageStack.animations:
        var page = container.page
        var anim = (page && page.animations && page.animations[animStr])
                ? page.animations[animStr] : (animations ? animations[animStr] : null)
        if (!anim) {
            console.log("WARNING: PageStack, animation not found: " + animStr)
            if (cleanup)
                container.cleanup()
            return
        }

        container.startAnimation(anim, immediate, animationType, cleanup)
    }

    /*! \internal */
    function _hasDifferentToolBars(inElement, outElement)
    {
        if (!inElement || !outElement)
            return true
        var toolBarIn = inElement.toolBarContainer
        var toolBarOut = outElement.toolBarContainer
        if (!toolBarIn || !toolBarOut || !toolBarIn.item || !toolBarOut.item)
            return true
        var different = (toolBarIn.item !== toolBarOut.item)

        // Support deprecated 'tools' API:
        if (!toolBarIn.item.toolsDeprecated)
            return different
        different = (toolBarIn.item.toolsDeprecated !== toolBarOut.item.toolsDeprecated)
        return different
    }

    /*! \internal */
    onContainerOrientationHintChanged: {
        var element = JSArray.current()
        if (element)
            _applyOrientationOnElement(element, false)
    }

    /*! \internal */
    function _applyOrientationOnElement(element, immediate)
    {
        var pageContainer = element.pageContainer
        var page = pageContainer.page
        // The host rotates the entire window, so page coordinates are already upright.
        pageContainer._orientation = containerOrientationHint
        if (page.hasOwnProperty("syncPageWithAnimation"))
            page.syncPageWithAnimation(containerOrientationHint === PageOrientation.LockLandscape
                                       ? "landscapeContentAnimation" : "portraitContentAnimation", immediate)
    }

    /*! \internal */
    function _getItemOrComponent(page)
    {
        // Inspect page. If its not an item, create an item from it.
        // If we cannot determine the type, we assume its a URL:
        if (page.hasOwnProperty("createObject"))
            return page
        else if (typeof page == "string")
            return Qt.createComponent(page)
        else if (page.hasOwnProperty("x"))
            return page
        else if (page.hasOwnProperty("page"))
            return _getItemOrComponent(page.page)
        else
            return Qt.createComponent(page)
    }

    /*! \internal Start a show/hide animation for the current (and only
        the current) toolbar. Also called from ToolBar.qml. */
    function _showToolBar(show, immediate)
    {
        // This implementation assumes that a toolbar is
        // available from the current page:
        var element = JSArray.current()
        var container = element.toolBarContainer
        if (show)
            _animate(container, "showToolBarAnimation", _animationTypeEnter, immediate, false)
        else
            _animate(container, "hideToolBarAnimation", _animationTypeExit, immediate, false)
    }

    /*! \internal Private exposed function intended for
    store/restore application support. */
    function __getStack()
    {
        return JSArray.pageStack
    }

    MouseArea {
        // Prevent user interaction to
        // a page e.g while animating:
        z: 100
        anchors.fill: parent
        enabled: blockUserInput
        /*! \internal */
        onClicked: {}
        /*! \internal */
        onPressed: {}
        /*! \internal */
        onReleased: {}
    }
}

