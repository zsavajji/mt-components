// N9 port: sample objects in place of Meltemi's JsonDb, for the types GeneratorUtil.js loads
// and the widgets look up (contact names, application settings).

var DAY = 24 * 3600 * 1000

function ago(days, hours) {
    return new Date(Date.now() - days * DAY - (hours || 0) * 3600 * 1000).toISOString()
}

function image(n) {
    return Qt.resolvedUrl("../images/" + n + ".png").toString()
}

function contact(uuid, first, last, phone, photo) {
    return { _uuid: uuid, _type: "com.nokia.mp.contacts.Contact", identifier: "com.nokia.call",
             name: { firstName: first, lastName: last, displayName: first + " " + last },
             phoneNumbers: [{ subType: "mobile", value: "tel:" + phone }],
             emails: [{ subType: "home", value: first.toLowerCase() + "@example.com" }],
             contactDetails: { photoUrl: photo ? image(photo) : "" },
             createdDateTime: ago(30) }
}

var objects = [
    contact("c1", "Anna", "Rossi", "+393331234567", "face0"),
    contact("c2", "Mark", "Brown", "+447700900123", "face1"),
    contact("c3", "Liisa", "Korhonen", "+358401234567", ""),
    { _uuid: "t1", _type: "com.nokia.mp.messaging.TextMessage", direction: "received", status: "Read",
      from: [{ address: "tel:+393331234567", contactUuid: "c1" }], sentDateTime: ago(0, 2),
      body: { text: "See you at eight in front of the cinema?", preview: "See you at eight in front of the..." } },
    { _uuid: "t2", _type: "com.nokia.mp.messaging.TextMessage", direction: "sent", status: "Sent",
      to: [{ address: "tel:+447700900123", contactUuid: "c2" }], sentDateTime: ago(1, 5),
      body: { text: "Running late, sorry!", preview: "Running late, sorry!" } },
    { _uuid: "m1", _type: "com.nokia.mp.messaging.MultimediaMessage", direction: "received",
      from: [{ address: "tel:+447700900123", contactUuid: "c2" }], subject: "Holiday photos",
      sentDateTime: ago(2), body: { preview: "Incredible weather, as you can see..." } },
    { _uuid: "e1", _type: "com.nokia.mp.messaging.MailMessage", direction: "received",
      from: [{ address: "liisa@example.com", contactUuid: "c3" }], subject: "Minutes from Monday", time: ago(0, 6) },
    { _uuid: "e2", _type: "com.nokia.mp.messaging.MailMessage", direction: "sent",
      to: [{ address: "anna@example.com", contactUuid: "c1" }], subject: "Concert tickets", time: ago(3) },
    { _uuid: "o1", _type: "com.nokia.mp.organizer.OrganizerEvent", displayName: "Team lunch", startDateTime: ago(-1) },
    { _uuid: "d1", _type: "com.nokia.mp.organizer.OrganizerTodo", displayName: "Buy train tickets", state: "NotStarted", startDateTime: ago(0) },
    { _uuid: "d2", _type: "com.nokia.mp.organizer.OrganizerTodo", displayName: "Call the bank", state: "InProgress", startDateTime: ago(1) },
    { _uuid: "j1", _type: "com.nokia.mp.journal.Journal", displayName: "Notes from the trip", startDateTime: ago(4), createdDateTime: ago(4) },
    { _uuid: "i1", _type: "com.nokia.mp.content.Image", displayName: "Harbour", url: image(2), createdDateTime: ago(1) },
    { _uuid: "i2", _type: "com.nokia.mp.content.Image", displayName: "Old town", url: image(5), createdDateTime: ago(5) },
    { _uuid: "a1", _type: "com.nokia.mp.core.Application", displayName: "Calendar", identifier: "com.nokia.mt.calendar",
      iconPath: image("calendar_icon") },
    { _uuid: "p1", _type: "com.nokia.mp.contacts.PersonView",
      value: { label: ["Mark", "Brown"], photoUrl: image("face1"),
               contacts: [{ name: { displayName: "Mark Brown" }, photoUrl: image("face1"),
                            email: { value: "mark@example.com" }, phoneNumbers: [{ value: "tel:+447700900123" }],
                            phoneNumber: { value: "tel:+447700900123" } }] } },
    { _type: "com.nokia.mp.settings.ApplicationSettings", identifier: "com.nokia.mt.calendar" }
]

// A JsonDb query's [?field="value"] terms (sort terms ignored), in its result format.
function query(q, limit) {
    var terms = [], re = /\[\?\s*([\w.]+)\s*=\s*"([^"]*)"\s*\]/g, m
    while ((m = re.exec(q)) !== null)
        terms.push(m)
    var data = objects.filter(function (o) {
        return terms.every(function (t) { return o[t[1]] === t[2] })
    }).slice(0, limit || objects.length)
    return { data: data, length: data.length }
}
