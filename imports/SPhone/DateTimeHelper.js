
function readCurrentLanguage(callbackSuccess, callbackFailure)
{
    function fs(result) {
        var size = result.data.length;
        if (size > 0) {
            var settings_rec = result.data[0].settings;
            for (var prop in settings_rec) {
                if (prop.indexOf('Language/') != -1) {
                    var langArray = prop.split('/');
                    if ((settings_rec[prop] == true) && (langArray.length == 2)) {
                        if (callbackSuccess)
                            callbackSuccess(langArray[1]);
                        return;
                    }
                }
            }
        }

        if (callbackFailure)
            callbackFailure();
    }

    function ff() {
        if (callbackFailure)
            callbackFailure();
    }

    var app_id = "com.noklab.nrcc.settings.Locale";
    var query = '[?_type="' + "LOCALE" + '\"][?identifier="' + app_id + '"]';
    myJsondb.query(query, fs, ff);
}


function readCurrentDateTimeSettings(callbackSuccess, callbackFailure)
{
    function langSuccess(lang)
    {
        function settingsSuccess(result)
        {
            if (result.data.length > 0) {
                if (callbackSuccess)
                    callbackSuccess(result.data[0]);
                else if (callbackFailure)
                    callbackFailure();
            }
        }

        function settingsFailure()
        {
            if (callbackFailure)
                callbackFailure();
        }

        function notificationCB(obj, action)
        {
            callbackSuccess(obj)
        }

        var query = '[?_type=\"DATETIME\"]'+'[?language=\"'+lang+'\"]';
        myJsondb.query(query, settingsSuccess, settingsFailure);

        myJsondb.notification(query, ['create','update'], notificationCB);
    }

    function langFailure()
    {
        if (callbackFailure)
            callbackFailure();
    }

    readCurrentLanguage(langSuccess, langFailure);
}
