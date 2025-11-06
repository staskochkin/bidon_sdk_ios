import Foundation
import Bidon
import BidMachine

final class BidMachineAdapter: NSObject, Adapter {
    
    // MARK: - Adapter Protocol
    
    static let identifier = "bidmachine"
    static let adapterVersion = "0.11.0.3.5.0"
    static let sdkVersion = BidMachineSdk.sdkVersion
    
    weak var delegate: AdapterDelegate?
    
    // MARK: - Initialization
    
    func initialize(context: AdapterInitializationContext, completion: @escaping (Result<Void, Error>) -> Void) {
        guard let sourceId = context.parameters["source_id"] as? String else {
            completion(.failure(AdapterError.invalidConfiguration("Missing source_id")))
            return
        }
        
        let configuration = BidMachineConfiguration()
        configuration.withTestMode(context.isTestMode)
        
        BidMachineSdk.shared.populate { builder in
            builder.withSourceId(sourceId)
            builder.withConfiguration(configuration)
        }
        
        BidMachineSdk.shared.initializeSdk { [weak self] in
            self?.delegate?.didInitialize(adapter: self!)
            completion(.success(()))
        }
    }
    
    // MARK: - Privacy
    
    func setGDPRConsent(_ consent: Bool) {
        BidMachineSdk.shared.regulationInfo.gdprConsent = consent
    }
    
    func setCCPAConsent(_ consent: Bool) {
        BidMachineSdk.shared.regulationInfo.uspConsent = consent ? "1YNN" : "1YYN"
    }
    
    func setCOPPAApplies(_ applies: Bool) {
        BidMachineSdk.shared.regulationInfo.coppaApplies = applies
    }
}

// MARK: - Adapter Error

enum AdapterError: Error {
    case invalidConfiguration(String)
    case initializationFailed(String)
    case adLoadFailed(String)
}

extension AdapterError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidConfiguration(let message):
            return "Invalid configuration: \(message)"
        case .initializationFailed(let message):
            return "Initialization failed: \(message)"
        case .adLoadFailed(let message):
            return "Ad load failed: \(message)"
        }
    }
}
