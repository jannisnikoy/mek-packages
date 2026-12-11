import Foundation
import StripeTerminal

extension CardDetails {
    func toApi() -> CardDetailsApi {
        return CardDetailsApi(
            brand: brand.toCardBrandApi(),
            country: country,
            expMonth: expMonth.toInt64(),
            expYear: expYear.toInt64(),
            funding: funding?.toCardFundingTypeApi(),
            last4: last4
        )
    }
}

extension CardPresentDetails {
    func toApi() -> CardPresentDetailsApi {
        let networksApi: CardNetworksApi? = {
            if let network, let brand = network.toCardBrandApi() {
                return CardNetworksApi(available: [brand], preferred: nil)
            }
            return nil
        }()
        return CardPresentDetailsApi(
            brand: brand.toCardBrandApi(),
            country: country,
            expMonth: expMonth.toInt64(),
            expYear: expYear.toInt64(),
            funding: funding?.toCardFundingTypeApi(),
            last4: last4,
            cardholderName: cardholderName,
            emvAuthData: emvAuthData,
            generatedCard: generatedCard,
            incrementalAuthorizationStatus: incrementalAuthorizationStatus.toApi(),
            networks: networksApi,
            receipt: receipt?.toApi()
        )
    }
}

extension IncrementalAuthorizationStatus {
    func toApi() -> IncrementalAuthorizationStatusApi? {
        switch self {
        case .unknown:
            return nil
        case .notSupported:
            return .notSupported
        case .supported:
            return .supported
        @unknown default:
            fatalError()
        }
    }
}

extension SCPNetworks {
    func toApi() -> CardNetworksApi {
        return CardNetworksApi(
            available: available?.compactMap { $0.toCardBrandApi() } ?? [],
            preferred: preferred
        )
    }
}

extension ReceiptDetails {
    func toApi() -> ReceiptDetailsApi {
        return ReceiptDetailsApi(
            accountType: accountType,
            applicationPreferredName: applicationPreferredName,
            authorizationCode: authorizationCode,
            authorizationResponseCode: authorizationResponseCode,
            applicationCryptogram: applicationCryptogram,
            dedicatedFileName: dedicatedFileName,
            transactionStatusInformation: transactionStatusInformation,
            terminalVerificationResults: terminalVerificationResults
        )
    }
}

// PARAMS

extension CardPresentParametersApi {
    func toHost() throws -> CardPresentParameters {
        let b = CardPresentParametersBuilder()
        if let it = captureMethod { b.setCaptureMethod(it.toHost()) }
        if let it = requestedPriority { b.setRequestedPriority(it.toHost()) }
        if let it = requestExtendedAuthorization { b.setRequestExtendedAuthorization(it) }
        if let it = requestIncrementalAuthorizationSupport { b.setRequestIncrementalAuthorizationSupport(it) }
        return try b.build()
    }
}

extension CardPresentCaptureMethodApi {
    func toHost() -> CardPresentCaptureMethod {
        switch self {
        case .manualPreferred:
            return .manualPreferred
        }
    }
}

extension CardPresentRoutingApi {
    func toHost() -> CardPresentRouting {
        switch self {
        case .domestic:
            return .domestic
        case .international:
            return .international
        }
    }
}
