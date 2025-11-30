import UIKit

final class KeyboardFix {
    static func apply() {
        // Remove the keyboard assistant bar (the thing causing constraints warnings)
        UITextField.appearance().inputAssistantItem.leadingBarButtonGroups = []
        UITextField.appearance().inputAssistantItem.trailingBarButtonGroups = []

        UITextView.appearance().inputAssistantItem.leadingBarButtonGroups = []
        UITextView.appearance().inputAssistantItem.trailingBarButtonGroups = []
    }
}
