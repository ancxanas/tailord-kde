#include "TailordControl.h"

#include <QDBusConnection>
#include <QDBusMessage>
#include <QDBusReply>

using namespace Qt::StringLiterals;

namespace {
inline constexpr QLatin1String SERVICE("com.tux.Tailor");
inline constexpr QLatin1String PATH("/com/tux/Tailor");
inline constexpr QLatin1String PROFILES_IFACE("com.tux.Tailor.Profiles");
inline constexpr QLatin1String LED_IFACE("com.tux.Tailor.Led");
}

TailordControl::TailordControl(QObject *parent)
    : QObject(parent)
{
    QDBusMessage listMsg = QDBusMessage::createMethodCall(SERVICE, PATH, PROFILES_IFACE, u"ListProfiles"_s);
    QDBusReply<QStringList> listReply = QDBusConnection::systemBus().call(listMsg);
    if (listReply.isValid()) {
        m_profiles = listReply.value();
    } else {
        qWarning() << "tailord: ListProfiles failed" << listReply.error().message();
    }

    QDBusMessage activeMsg = QDBusMessage::createMethodCall(SERVICE, PATH, PROFILES_IFACE, u"GetActiveProfileName"_s);
    QDBusReply<QString> activeReply = QDBusConnection::systemBus().call(activeMsg);
    if (activeReply.isValid()) {
        m_activeProfile = activeReply.value();
    } else {
        qWarning() << "tailord: GetActiveProfileName failed" << activeReply.error().message();
    }
}

TailordControl::~TailordControl() = default;

QStringList TailordControl::profiles() const
{
    return m_profiles;
}

QString TailordControl::activeProfile() const
{
    return m_activeProfile;
}

bool TailordControl::setActiveProfile(const QString &name)
{
    QDBusMessage msg = QDBusMessage::createMethodCall(SERVICE, PATH, PROFILES_IFACE, u"SetActiveProfileName"_s);
    msg << name;
    QDBusReply<void> reply = QDBusConnection::systemBus().call(msg);
    if (!reply.isValid()) {
        const QString err = reply.error().message();
        qWarning() << "tailord: SetActiveProfileName failed:" << err;
        emit errorOccurred("SetActiveProfileName", err);
        return false;
    }

    if (!reload()) {
        return false;
    }

    m_activeProfile = name;
    emit activeProfileChanged();
    return true;
}

bool TailordControl::reload()
{
    QDBusMessage msg = QDBusMessage::createMethodCall(SERVICE, PATH, PROFILES_IFACE, u"Reload"_s);
    QDBusReply<void> reply = QDBusConnection::systemBus().call(msg);
    if (!reply.isValid()) {
        const QString err = reply.error().message();
        qWarning() << "tailord: Reload failed:" << err;
        emit errorOccurred("Reload", err);
        return false;
    }
    return true;
}

bool TailordControl::overrideColor(int r, int g, int b)
{
    QDBusMessage msg = QDBusMessage::createMethodCall(SERVICE, PATH, LED_IFACE, u"OverrideColor"_s);
    msg << QStringLiteral(R"({"r":%1,"g":%2,"b":%3})").arg(r).arg(g).arg(b);
    QDBusReply<void> reply = QDBusConnection::systemBus().call(msg);
    if (!reply.isValid()) {
        const QString err = reply.error().message();
        qWarning() << "tailord: OverrideColor failed:" << err;
        emit errorOccurred("OverrideColor", err);
        return false;
    }
    return true;
}
