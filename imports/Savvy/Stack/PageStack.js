var items = [];

function push(component)
{
    var item = pageContainer.createObject(content);
    if (item == null)
        return null;

    var page = component.createObject(item);
    if (page == null) {
        item.destroy();
        return null;
    }

    item.page = page;
    item.index = items.length;

    items.push(item);

    if (items.length > 1) {
        item.y = 40;
        item.opacity = 0;
    }

    restore();
    updateExternal();

    return page;
}

function pop()
{
    if (items.length == 0)
        return false;

    var item = items.pop();
    item.move("bottom");
    updateExternal();

    return true;
}

function set(item)
{
    while (items.length) {
        var lastItem = items.pop();

        if (lastItem.page != item)
            lastItem.move("bottom");
        else {
            items.push(lastItem);
            break;
        }
    }

    restore()
    updateExternal();

    return true;
}

function updateExternal()
{
    var count = items.length;
    pageStack.pageCount = count;
    pageStack.currentPage = count > 0 ? items[count - 1].page : null;

    for (var i = 0; i < count; i++)
        items[i].page.current = (pageStack.currentPage == items[i].page);
}

function reconfigure(y)
{
    var count = items.length;
    var dy = y / Math.max(1, count - 1);
    var fy = 0;

    for (var i = 0; i < count; i++) {
        items[i].y = fy;
        fy += dy + items[i].page.margin;
    }
}

function restore()
{
    content.locked = false;

    var count = items.length;
    for (var i = 0; i < count; i++) {
        items[i].move("top");
        items[i].page.stacked = false;
    }
}

function displayOpened()
{
    content.locked = true;

    var count = items.length;
    for (var i = 0; i < count; i++)
        items[i].move("middle");
}
