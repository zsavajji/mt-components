Date.prototype.setISO8601 = function (string) {
    var regexp = "([0-9]{4})(-([0-9]{2})(-([0-9]{2})" +
        "(T([0-9]{2}):([0-9]{2})(:([0-9]{2})(\.([0-9]+))?)?" +
        "(Z|(([-+])([0-9]{2}):([0-9]{2})))?)?)?)?";
    var d = string.match(new RegExp(regexp));

    var offset = 0;
    var date;
    try {
        date = new Date(d[1], 0, 1);

        if (d[3]) { date.setMonth(d[3] - 1); }
        if (d[5]) { date.setDate(d[5]); }
        if (d[7]) { date.setHours(d[7]); }
        if (d[8]) { date.setMinutes(d[8]); }
        if (d[10]) { date.setSeconds(d[10]); }
        if (d[12]) { date.setMilliseconds(Number("0." + d[12]) * 1000); }
        if (d[14]) {
            offset = (Number(d[16]) * 60) + Number(d[17]);
            offset *= ((d[15] == '-') ? 1 : -1);
        }
    } catch(err) {
        date = new Date()
    }

    offset -= date.getTimezoneOffset();
    var time = (Number(date) + (offset * 60 * 1000));
    this.setTime(Number(time));
}

function intString(val, width) {
    var str = val.toString();
    var len = str.length;
    for (var i = 0; i < (width-len); i++)
        str = '0' + str;

    return str;
}

Date.prototype.getISO8601String = function() {
    return (this.getUTCFullYear() + '-' +
            intString(this.getUTCMonth() + 1, 2) + '-' +
            intString(this.getUTCDate(), 2) + 
            'T' +
            intString(this.getUTCHours(), 2) + ':' +
            intString(this.getUTCMinutes(), 2) + ':' +
            intString(this.getUTCSeconds(), 2) + 'Z');
}
