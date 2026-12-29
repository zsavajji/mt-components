// The showcase: Nokia's widget gallery for Meltemi's components, plus pages for the other
// modules. QML is next to the binary (qml/), the modules one level up (../imports).
#include <QDBusConnection>
#include <QDBusMessage>
#include <QGuiApplication>
#include <QLoggingCategory>
#include <QQmlEngine>
#include <QQuickView>

class ShowcaseView : public QQuickView
{
    Q_OBJECT
    Q_CLASSINFO("D-Bus Interface", "org.meltemi.Showcase")

public slots:
    Q_SCRIPTABLE void activate()
    {
        if (windowState() == Qt::WindowMinimized)
            showFullScreen();
        raise();
        requestActivate();
    }
};

int main(int argc, char **argv)
{
    // Qt 5.15 warns about every "onFoo:" handler in a Connections, and Mt has many.
    QLoggingCategory::setFilterRules(QStringLiteral("qt.qml.connections=false"));
    // No texture atlas: on the SGX530, adding an image to the (in-use) atlas stalled the frame
    // (new pages ~340 ms, the first menu ~200 ms, going back ~100 ms). Separate textures cost
    // nothing measurable here (list flicks: ~9 ms a frame either way).
    if (!qEnvironmentVariableIsSet("QSG_ATLAS_SIZE_LIMIT"))
        qputenv("QSG_ATLAS_SIZE_LIMIT", "1");
    QGuiApplication app(argc, argv);
    const QString dir = QCoreApplication::applicationDirPath();
    ShowcaseView view;
    auto bus = QDBusConnection::sessionBus();
    const QString service = QStringLiteral("org.meltemi.Showcase");
    const QString objectPath = QStringLiteral("/Showcase");
    if (bus.isConnected()) {
        bus.registerObject(objectPath, &view, QDBusConnection::ExportScriptableSlots);
        if (!bus.registerService(service)) {
            bus.send(QDBusMessage::createMethodCall(service, objectPath, service,
                                                    QStringLiteral("activate")));
            return 0;
        }
    }
    view.engine()->addImportPath(dir + QStringLiteral("/../imports"));
    view.setResizeMode(QQuickView::SizeRootObjectToView);
    view.setSource(QUrl::fromLocalFile(dir + QStringLiteral("/qml/main.qml")));
    view.showFullScreen();
    return app.exec();
}

#include "main.moc"
