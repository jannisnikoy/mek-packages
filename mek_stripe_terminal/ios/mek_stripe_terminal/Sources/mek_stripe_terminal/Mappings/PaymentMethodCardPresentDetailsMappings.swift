import Foundation
import StripeTerminal

extension PaymentMethodCardPresentDetails {
    func toApi() -> CardPresentDetailsApi {
        return CardPresentDetailsApi(
            brand: brand.toCardBrandApi(),
            country: country,
            expMonth: expMonth?.toInt64() ?? 0,
            expYear: expYear?.toInt64() ?? 0,
            funding: funding?.toCardFundingTypeApi(),
            last4: last4,
            cardholderName: cardholderName,
            emvAuthData: nil,
            generatedCard: nil,
            incrementalAuthorizationStatus: nil,
            networks: networks?.toApi(),
            receipt: nil
        )
    }
}

extension String {
    func toCardBrandApi() -> CardBrandApi? {
        switch self {
        case "amex": return .amex
        case "diners_club", "diners": return .dinersClub
        case "discover": return .discover
        case "jcb": return .jcb
        case "mastercard": return .masterCard
        case "unionpay": return .unionPay
        case "visa": return .visa
        case "interac": return .interac
        case "eftpos_au": return .eftposAu
        default: return nil
        }
    }

    func toCardFundingTypeApi() -> CardFundingTypeApi? {
        switch self {
        case "credit": return .credit
        case "debit": return .debit
        case "prepaid": return .prepaid
        default: return nil
        }
    }
}