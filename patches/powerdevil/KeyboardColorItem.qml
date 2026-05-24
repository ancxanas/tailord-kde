// SPDX-FileCopyrightText: 2024 Natalie Clarius <natalie.clarius@kde.org>
// SPDX-FileCopyrightText: 2025 Acer RGB contributors
//
// SPDX-License-Identifier: GPL-2.0-or-later

import QtQuick
import QtQuick.Layouts

import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents3

import com.tux.tailor.control

Item {
    id: root

    implicitHeight: col.implicitHeight + Kirigami.Units.smallSpacing
    property string text: ""

    TailordControl { id: tailord }

    ColumnLayout {
        id: col
        anchors {
            left: parent.left; right: parent.right; top: parent.top
            margins: Kirigami.Units.smallSpacing
        }
        spacing: Kirigami.Units.smallSpacing

        RowLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.gridUnit

            Kirigami.Icon {
                source: "input-keyboard-color"
                Layout.preferredWidth: Kirigami.Units.iconSizes.medium
                Layout.preferredHeight: Kirigami.Units.iconSizes.medium
            }

            PlasmaComponents3.Label {
                text: root.text
                textFormat: Text.PlainText
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
        }

        ProfileGrid {
            Layout.fillWidth: true
            model: tailord.profiles
            activeProfile: tailord.activeProfile
            onProfileClicked: (name) => tailord.setActiveProfile(name)
        }
    }
}
