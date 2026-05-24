#pragma once

#include <QObject>
#include <QStringList>
#include <qqmlregistration.h>

class TailordControl : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QStringList profiles READ profiles NOTIFY profilesChanged)
    Q_PROPERTY(QString activeProfile READ activeProfile NOTIFY activeProfileChanged)

public:
    explicit TailordControl(QObject *parent = nullptr);
    ~TailordControl() override;

    QStringList profiles() const;
    QString activeProfile() const;

    Q_INVOKABLE bool setActiveProfile(const QString &name);
    Q_INVOKABLE bool reload();
    Q_INVOKABLE bool overrideColor(int r, int g, int b);

Q_SIGNALS:
    void profilesChanged();
    void activeProfileChanged();
    void errorOccurred(const QString &method, const QString &message);

private:
    QStringList m_profiles;
    QString m_activeProfile;
};
