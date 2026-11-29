import QtQuick
import Opela.Style
import Opela.Ui

// Fenêtre ordinaire pour l'instant. Échap la ferme.
AppWindow {
    title: "Lanceur"
    width: 560
    height: 420

    Shortcut {
        sequence: "Escape"
        onActivated: Qt.quit()
    }

    Rectangle {
        id: searchBox
        anchors { top: parent.top; left: parent.left; right: parent.right; margins: Theme.spacing * 2 }
        height: 44
        radius: Theme.radius
        color: Theme.sidebar
        border.width: 1
        border.color: search.activeFocus ? Theme.accent : Theme.border

        TextInput {
            id: search
            anchors { fill: parent; leftMargin: Theme.spacing; rightMargin: Theme.spacing }
            focus: true
            clip: true
            color: Theme.text
            selectionColor: Theme.accent
            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeBody
            verticalAlignment: TextInput.AlignVCenter

            Text {
                anchors.fill: parent
                visible: search.text.length === 0 && search.preeditText.length === 0
                text: "Rechercher une application…"
                color: Theme.textMuted
                font: search.font
                verticalAlignment: Text.AlignVCenter
            }
        }
    }

    Item {
        anchors {
            top: searchBox.bottom
            bottom: parent.bottom
            left: parent.left
            right: parent.right
            margins: Theme.spacing * 2
        }

        EmptyState {
            anchors.centerIn: parent
            width: parent.width
            title: "Aucun résultat"
            description: "L'indexation des applications n'est pas encore implémentée."
        }
    }
}
