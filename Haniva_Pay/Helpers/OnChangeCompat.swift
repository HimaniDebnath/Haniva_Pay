import SwiftUI

extension View {
    /// A compatibility wrapper for `.onChange` that works on all iOS versions.
    func onChangeCompat<Value: Equatable>(
        _ value: Value,
        initial: Bool = false,
        perform: @escaping (Value) -> Void
    ) -> some View {
        if #available(iOS 17, macOS 14, *) {
            return AnyView(
                self.onChange(of: value, initial: initial) { _, newValue in
                    perform(newValue)
                }
            )
        } else {
            return AnyView(
                self.onChange(of: value) { newValue in
                    perform(newValue)
                }
            )
        }
    }
}
