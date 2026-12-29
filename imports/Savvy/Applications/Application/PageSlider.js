var items = [];
var pendingItems = [];
var breadcrumbWidthPop;
var actualNumber

function push(component, string)
{
    var item = pageContainer.createObject(content);
    if (item == null)
        return null;

    var page = component.createObject(item);

    if (page == null) {
        console.log(component.errorString);
        item.destroy();
        return null;
    }

    if (items.length > 0) {
        items[items.length-1].page.leave()
    }
    page.open()

    item.page = page;
    items.push(item);
    update("push");

    return page;
}

function pop(value) {

    if(!value) {
        destroyItem.running = true;

        var item = items.pop();
        item.page.close()
        item.page.opacity = 0;
        item.page.scale = 0.8;
        item.destroy(400)

        if (items.length > 0) {
            items[items.length-1].page.returnTo()
        }

        update("pop");
    } else {

        // TO DO - trigger close and leave signals
        print('TODO - PageSlider.js - pop()')

        var pressedItem = value + 1;
        for(var i = items.length; i >= pressedItem; i--) {
            destroyItem.running = true;
            var item = items.pop();
            item.destory(400)
            update("pop");
        }
    }
    return true;
}

function update(value) {

    var index = items.length - 1;
    pageSlider.pageCount = items.length;

    for (var i = 0; i < items.length; i++) {
            items[i].page.opacity = 0;
            items[i].page.scale = 1.2;
    }

    if (index >= 0) {
        var page = items[index].page;
        page.opacity = 1;
        page.scale = 1;
        pageSlider.currentPage = page;
    } else {
        pageSlider.currentPage = null;
    }

}


function getPage(i) {
    var idx = (items.length-1) + i
    if (idx > -1) {
        return items[idx].page
    } else {
        print('ERROR - PageSlider.getPage() - index not found')
        return items[items.length-1].page
    }
}

function changeItemsState()
{
    for (var i = 0; i < items.length; i++){
        if(i < items.length-1) {
            items[i].page.state = "smaller"
        } else {
            items[i].page.state = "active"
        }
    }
}

function reorganizeItems(value)
{
    items[value-1].z = 60

    for (var i = value; i < items.length; i++){
        items[i].page.state = "aftermenu"
    }
}

function finalize()
{
//    print('PageSLider.js - finalize')
//    for (var i = 0; i < items.length; i++) {
//        //items[i].page.visible = (i == items.length - 1);
//        if(i == items.length - 1) {
//            print(' ' + (items[i].page.opacity == 1));
//            print(' ' + (items[i].page.scale == 1));
//        } else {
//            print(' ' + (items[i].page.opacity == 0));
//            print(' ' + (items[i].page.scale == 1.2));
//        }
//    }
//    print(' ')

}
