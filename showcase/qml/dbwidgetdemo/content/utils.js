var _callback;

var log = function(msg, sender) {
    if (_callback) { _callback(msg, sender); }
}

var attach = function(handler) {
    _callback = handler;
}

function cleanFileName(fn) {
    var fnString = String(fn);
    var idx = fnString.indexOf("Page.qml");
    if (idx === -1)
        idx = fnString.indexOf(".");
    return fnString.substring(0, idx);
}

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
                        model.appendObject(resultObj.data[idx])
                    }
                },
                 // Function is called in case of a database error
                 function(msg, code)
                 {
                     console.debug("dbwidgetdemo:", msg);
                 })
}
