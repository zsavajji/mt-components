.pragma library
// N9 port: sample people instead of JsonDb's com.nokia.mp.contacts.PersonListView.
// [first name, last name, phone, email, favorite]
var people = [
    ["Alessia", "Romano", "+39 333 101 2020", "alessia@example.com", 1],
    ["Anders", "Lindqvist", "+46 70 555 0101", "", 0],
    ["Bruno", "Costa", "+351 912 345 678", "bruno.costa@example.com", 0],
    ["Chen", "Wei", "+86 138 0013 8000", "chen.wei@example.com", 1],
    ["Daniela", "Moreno", "", "daniela@example.com", 0],
    ["Elina", "Virtanen", "+358 40 123 4567", "elina@example.fi", 1],
    ["Fatima", "Haddad", "+971 50 123 4567", "", 0],
    ["Giorgio", "Ferri", "+39 347 555 1234", "giorgio@example.com", 0],
    ["Hanna", "Nieminen", "+358 50 765 4321", "", 1],
    ["Isabel", "Santos", "", "isabel.santos@example.com", 0],
    ["Jonas", "Berg", "+47 912 34 567", "jonas@example.no", 0],
    ["Kaisa", "Laine", "+358 44 222 3344", "kaisa.laine@example.fi", 1],
    ["Lucas", "Oliveira", "+55 11 91234 5678", "", 0],
    ["Maria", "Rossi", "+39 320 111 2233", "maria.rossi@example.com", 1],
    ["Nikos", "Papadopoulos", "+30 694 123 4567", "nikos@example.gr", 0],
    ["Olga", "Ivanova", "", "olga@example.com", 0],
    ["Pablo", "García", "+34 612 345 678", "pablo@example.es", 1],
    ["Riikka", "Mäkinen", "+358 40 998 8776", "", 0],
    ["Sofia", "Esposito", "+39 339 876 5432", "sofia@example.com", 0],
    ["Tomás", "Silva", "+351 936 123 456", "tomas@example.pt", 0],
    ["Yuki", "Tanaka", "+81 90 1234 5678", "yuki@example.jp", 1]
]

// Refills model with the people matching filterMode (phone, email, person, emailOrPhone).
// The list's first entry has no sectionLabel: ContactPicker hosts the favourites grid in it.
function fill(model, filterMode, favoritesOnly) {
    model.clear()
    if (!favoritesOnly)
        model.append({ personId: "", sectionLabel: "" })
    for (var i = 0; i < people.length; ++i) {
        var p = people[i]
        if ((filterMode === "phone" && !p[2]) || (filterMode === "email" && !p[3])
                || (filterMode === "emailOrPhone" && !p[2] && !p[3]) || (favoritesOnly && !p[4]))
            continue
        var e = { personId: "sample-" + i, sectionLabel: p[0] + " " + p[1], firstName: p[0],
                  lastName: p[1], initials: p[0][0] + p[1][0] }
        if (p[2]) e.primaryPhone = { context: "mobile", value: p[2] }
        if (p[3]) e.primaryEmail = { context: "home", value: p[3] }
        model.append(e)
    }
}
