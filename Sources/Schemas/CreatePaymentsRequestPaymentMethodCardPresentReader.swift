import Foundation

/// The reader that collects the payment. Use `tap_to_pay` for the phone or tablet itself. Use `bluetooth_reader` for a card reader paired over Bluetooth. Use `smart_reader` for an internet-connected reader paired with a code. Omit it when the point of sale doesn't know.
public enum CreatePaymentsRequestPaymentMethodCardPresentReader: String, Codable, Hashable, CaseIterable, Sendable {
    case tapToPay = "tap_to_pay"
    case bluetoothReader = "bluetooth_reader"
    case smartReader = "smart_reader"
}