/****************************************************************************
**
** Copyright (C) 2011 Nokia Corporation and/or its subsidiary(-ies).
** All rights reserved.
**
** This file is part of the Meltemi project, do not distribute
**
****************************************************************************/

var days = [
    'today', 'yesterday', 'earlier'
]


var DAY = 1000 * 60 * 60 * 24

/**
  * <reads saved for later objects into given list model>
  * @author          <Thomas Kaspar>
  * @date            <05.07.2011>
  **/
function loadObjectsByType(type, sort, max, model)
{
    // check if application exists
    jsondb.find({'query': '[?_type="' + type +'"]' + sort, 'limit': max},
                 // Function is called if query was successful
                 function(resultObj)
                 {
//                    console.log("########## result found: " + JSON.stringify(resultObj))
                    for(var idx = 0; idx < resultObj.data.length; idx++)
                    {
//                        console.log("****############################**** : " + resultObj.data[idx]._type)
//                        console.log(JSON.stringify(resultObj.data[idx]))
                        model.append({ "dataObject": resultObj.data[idx], "checked": false});
                    }
                },
                 // Function is called in case of a database error
                 function(msg, code)
                 {
                     console.log("dbwidgetdemo:", msg);
                 })
}

function _generateContent(myObjectsListModel)
{
    // generate all types of objects All":
    //"Contacts"
    myObjectsListModel.append({ "dataObject": _generateContactsAndRecents(), "checked": false});
    //"SMS":
    myObjectsListModel.append({ "dataObject": _generateSMSMessages(), "checked": false});
    //"MMS":
    myObjectsListModel.append({ "dataObject": _generateMMSMessages(), "checked": false});
    //"OrganizerEvent":
    myObjectsListModel.append({ "dataObject": _generateOrganizerEvents(), "checked": false});
    //"OrganizerTodo":
    myObjectsListModel.append({ "dataObject": _generateOrganizerTodos(), "checked": false});
    //"Email":
    myObjectsListModel.append({ "dataObject": _generateMailMessages(), "checked": false});
    //"Image":
    myObjectsListModel.append({ "dataObject": _generateImages(), "checked": false});
    //"Video"
    myObjectsListModel.append({ "dataObject": _generateVideos(), "checked": false});
    //"Contact bucket"
    // N9 port: not appended, _generateContactBucket() is all commented out (returns undefined)
    //myObjectsListModel.append({ "dataObject": _generateContactBucket(), "checked": false});


    var nrOfObjects = 5;    // number of objects that will be loaded
    loadObjectsByType("com.nokia.mp.journal.Journal", "[\\createdDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.content.Image", "[\\createdDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.contacts.Contact", "[/name.firstName]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.organizer.OrganizerEvent", "[/startDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.messaging.TextMessage", "[\\sentDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.organizer.OrganizerTodo", "[/startDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.messaging.MultimediaMessage", "[\\sentDateTime]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.messaging.MailMessage", "[/time]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.core.Application", "[/displayName]", nrOfObjects, myObjectsListModel);
    loadObjectsByType("com.nokia.mp.contacts.PersonView", "", nrOfObjects, myObjectsListModel);


}

function _generateContactsAndRecents()
{

    var obj = {"_uuid": "", "_type": "com.nokia.mp.contacts.Contact"};
    obj.identifier = 'com.nokia.call';
    obj.name = {};
    obj.name.firstName = 'Christopher';
    obj.name.lastName = 'Williams';
    obj.name.displayName = obj.name.lastName + ", " + obj.name.firstName;
    obj.phoneNumbers = [];
    obj.phoneNumbers.push({"subType": "home", "value": "tel: +358501234567"});
    obj._owner = "com.nokia.contacts"
    obj.time = randomTime(days[Math.floor(Math.random()*days.length)]); //"2011-04-22T13:01:20Z"
    obj.createdDateTime = obj.time;
    obj.emails = [];
    obj.emails.push({subType: "home", value: obj.name["firstName"] + "." + obj.name["lastName"] + "@ovi.com"});
    obj.contactDetails = {};
    obj.contactDetails.photoUrl = Qt.resolvedUrl("../images/face1.png").toString();
    obj.iconUrl = obj.contactDetails.photoUrl;
    obj.summary = obj.name.firstName + " " + obj.name.lastName;

    return obj;
}


function _generateSMSMessages()
{
    var phoneNumbers = [];
    phoneNumbers.push({"subType": "home", "value": "tel: +358501234567"});
    var msg = {"_uuid": "", "_type":"com.nokia.mt.messaging.TextMessage"}
    msg.direction = "Received";
    msg.status = "Read";
    msg.from = {};
    msg.from.address = phoneNumbers[0].value;
    msg.sentDateTime = randomTime(days[Math.floor(Math.random()*days.length)]); //"2011-04-22T13:01:20Z"
    msg.time = randomTime(days[Math.floor(Math.random()*days.length)]);
    msg.createdDateTime = msg.time;
    msg._owner = "com.nokia.messaging"
    msg["body"] = {};
    msg["body"].text = "Okay, it just came to my mind that perhaps we should also consider Goa as a place for our trip? I heard Bill & Jane are there and you should just see the photos they sent me.\n" +
            "Let's discuss this tonight, OK? I'm so eager to get going."
    if (msg["body"].text.length > 40)
        msg["body"].preview = msg["body"].text.substr(0, 37) + "...";
    else
        msg["body"].preview = msg["body"].text;
    return msg;
}


function _generateMMSMessages()
{    
    var phoneNumbers = [];
    phoneNumbers.push({"subType": "home", "value": "tel: +358501234567"});
    var msg = {"_uuid": "", "_type":"com.nokia.mp.messaging.MultimediaMessage"}
    msg.direction = "Received";
    msg.status = "Read";
    msg.from = {};
    msg.from.address = phoneNumbers[0].value;
    msg.sentDateTime = randomTime(days[Math.floor(Math.random()*days.length)]); //"2011-04-22T13:01:20Z"
    msg.time = randomTime(days[Math.floor(Math.random()*days.length)]);
    msg.createdDateTime = msg.time;
    msg._owner = "com.nokia.messaging"
    msg["body"] = {};
    msg["body"].text = "Okay, it just came to my mind that perhaps we should also consider Goa as a place for our trip? I heard Bill & Jane are there and you should just see the photos they sent me.\n" +
            "Let's discuss this tonight, OK? I'm so eager to get going."
    msg.attachments = [];
    msg.attachments.push({"type": "text", "text": "Incredible weather, as you can see from the photo:", "source": "dbwidgetdemo/mms_content1.txt"});
    if (msg["body"].text.length > 40)
        msg["body"].preview = msg["body"].text.substr(0, 37) + "...";
    else
        msg["body"].preview = msg["body"].text;
    return msg;

}

function _generateOrganizerEvents()
{
    var obj = {"_uuid": "", "_type":"com.nokia.mp.organizer.Event"};
    obj.identifier = 'com.nokia.call';
    obj.summary = 'Office meeting';
    obj.displayName = obj.summary;
    obj.startDateTime = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.createdDateTime = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.iconUrl = Qt.resolvedUrl("../images/calendar_icon.png");

    return obj;
}

function _generateOrganizerTodos()
{
    var obj = {"_uuid": "", "_type":"com.nokia.mp.organizer.ToDo"};
    obj.identifier = 'com.nokia.call';
    obj.summary = 'Call the bank';
    obj.displayName = obj.summary;
    obj.startDateTime = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.createdDateTime = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.state = 'NotStated';
    obj.iconUrl = Qt.resolvedUrl("../images/calendar_icon.png");

    return obj;
}

function _generateMailMessages()
{
    var obj = {"_uuid": "", "_type":"com.nokia.mp.contacts.Contact", "photoUuid": "0"}
    obj.identifier = 'com.nokia.call';
    obj.summary = "Some mail message";
    obj.name = {}
    obj.name.firstName = 'Christopher';
    obj.name.lastName = 'Williams';
    obj.name.displayName = obj.name.lastName+" "+obj.name.firstName
    obj.phoneNumbers = []
    obj.phoneNumbers.push({"subType": "home", "value": "tel: +358501234567"});
    obj.createdDateTime = randomTime(days[Math.floor(Math.random()*days.length)])
    obj.emails = []
    obj.emails.push({subType: "home", value: obj.name["firstName"] + "." + obj.name["lastName"] + "@ovi.com"})
    obj._owner = "com.nokia.contacts"
    obj.time = randomTime(days[Math.floor(Math.random()*days.length)]); //"2011-04-22T13:01:20Z"
    obj.createdDateTime = obj.time;

    return obj;
}


function _generateImages()
{
    var img = imageLoader.createObject(app);
    var obj = {"_uuid": "", "_type":"com.nokia.mp.content.Image"};
    obj._owner = "com.nokia.gallery";
    obj.mimeType = "image/png";
    obj.time = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.createdDateTime = obj.time;
    obj.displayName = "Demo Image";
    obj.url = img.source = Qt.resolvedUrl("../images/demo.png").toString();
    obj.width = img.width;
    obj.height = img.height;
    obj.rating = { "value": 3 };

    img.destroy();

    return obj;
}


function _generateVideos()
{
    var obj = {"_uuid": "", "_type":"com.nokia.mp.content.Video"};
    obj._owner = "com.nokia.videoplayer";
    obj.mimeType = "video/avi";
    obj.time = randomTime(days[Math.floor(Math.random()*days.length)]);
    obj.createdDateTime = obj.time;
    obj.displayName = "Demo Video";
    obj.url = Qt.resolvedUrl("../images/test.avi").toString();
    obj.length = 100;
    obj.lastPosition = 5;
    obj.thumbnails = [{ "url": Qt.resolvedUrl("../images/demo.png").toString() }]; // N9 port: the Video widgets read it

    return obj;
}


function _generateContactBucket()
{

//        for (var i = 1; i <= nrOfObjects; i++) {
//            var subItemArray = {"length" : 3};
//            subItemArray[0] = {"dataObject": {"body":{"text":"I <3 you","preview":"I <3 you"},"time":"2011-09-05T13:58:50.554Z","sentDateTime":"2011-09-20T04:16:45.629Z","to":[{"address":"tel:+358507654321","contactUuid":"5a1df8b9-0188-590f-337b-28c39d59e6febd7e"}],"_version":"Vc18d5def884de58a","_uuid":"a032314a-a878-53a2-dd43-16eb393081746b98","_type":"com.nokia.mp.messaging.TextMessage","_owner":"","direction":"sent","createdDateTime":"2011-09-05T13:58:50.554Z","status":"Sent"}}
//            subItemArray[1] = {"dataObject": {"body":"<html><body>Hi. Sent out to you because I want to see if my Email works. There is only text and subject in this msg.</body></html>","unread":"","time":"2011-08-06T22:57:55.639Z","to":[{"address":"Lisa.Kennedy@ovi.com"}],"from":[{"address":"Martin.Cooper@ovi.com","contactUuid":"97aaa16b-2c52-51ed-559d-1920502879ec0812"}],"summary":"wow, another eMail","_version":"V9ac3e6ec0b79ab50","_uuid":"b948abc5-472b-54a5-8d37-c19efa843c038b62","_type":"com.nokia.mp.messaging.MailMessage","_owner":"","direction":"received","subject":"Sent out my first Email today","createdDateTime":"2011-08-06T22:57:55.639Z","status":""}}
//            subItemArray[2] = {"dataObject": {"value":{"states":{},"contacts":[{"favoriteRating":null,"name":{"displayName":"Brooks, Steven","firstName":"Steven","lastName":"Brooks"},"photoUrl":null,"phone":null,"email":{"value":"Steven.Brooks@ovi.com","subType":"home"},"contactUuid":"c7bd5a7e-ac03-5876-4923-0e5db48137d274fa","personPriority":0}],"favoriteRating":0,"nameRef":0,"visible":true,"phoneRef":null,"_refcount":1,"contactLinkRef":0,"photoUrlRef":null,"emailRef":0},"_version":"V20d384cc07e7856a","key":"c7bd5a7e-ac03-5876-4923-0e5db48137d274fa","_uuid":"eccb6841-cfbd-5e74-8790-7a9a182f0bfc596a","_type":"com.nokia.mp.contacts.PersonView","_owner":"com.nrcc.noklab.JsonDb","reduceUuid":"bb06f39f-60e0-50de-8c9b-a4279875c8edadc8"}}
//            widgetListView.appendObject({"_type": "com.nokia.mp.Bucket", "comment": "3 new events", "dataObject": {"contactDetails":{},"time":"2011-09-20T07:25:39.391Z","name":{"displayName":"Tool, Chris","firstName":"Chris","lastName":"Tool"},"summary":"Chris Tool","_version":"V380ecf4ef440a29a","emails":[{"value":"Chris.Tool@ovi.com","subType":"home"}],"phoneNumbers":[{"value":"tel:173317","subType":"home"}],"_uuid":"02c7153d-f1b3-5dcc-2985-6dc4d7ea1b1be986","_type":"com.nokia.mp.contacts.Contact","_owner":"","identifier":"com.nokia.call","createdDateTime":"2011-09-20T07:25:39.391Z"}, subItems: subItemArray})
//        }
}

function randomTime(day) {
    var currentTime = new Date()
    var newDateInMilliseconds

    switch (day) {
    case "today":
        newDateInMilliseconds = randomIntFromTo(currentTime.getTime() - DAY, currentTime.getTime())
        break;
    case "yesterday":
        newDateInMilliseconds = randomIntFromTo(currentTime.getTime()  - DAY * 2, currentTime.getTime()  - DAY)
        break;
    case "earlier":
        newDateInMilliseconds = randomIntFromTo((currentTime.getTime()  - DAY * 100), (currentTime.getTime()  - DAY * 2))
        break;
    default:
        return "1970-01-01T00:00:00Z"
    }

    var newDateObject = new Date(newDateInMilliseconds)
    return newDateObject.toISOString()
}

function randomIntFromTo(from, to) {
       return Math.floor(Math.random() * (to - from + 1) + from);
}

