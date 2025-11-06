//
//  BidMachineBiddingDemandProvider.swift
//  BidonAdapterBidMachine
//
//  Created by Bidon Team on 31.05.2023.
//

import Foundation
import UIKit
import BidMachine
import Bidon

class BidMachineBiddingDemandProvider<AdObject>: BidMachineBaseDemandProvider<AdObject>, BiddingDemandProvider
where AdObject: BidMachineAdProtocol {
    struct BiddingResponse: Codable {
        var payload: String
    }

    func collectBiddingToken(
        auctionKey: String?,
        biddingTokenExtras: BidMachineAdUnitExtras,
        response: @escaping (Result<String, MediationError>) -> ()
    ) {
        let key = auctionKey.flatMap { $0.isEmpty ? nil : $0 } ?? "default"
        let placementId = biddingTokenExtras.placements?[key] as? String
        
        let placement: BidMachinePlacement
        do {
            placement = try BidMachineSdk.shared.placement(from: placementFormat) { builder in
                if let placementId {
                    builder.withPlacementId(placementId)
                }
                builder.withCustomParameters([String: Any]())
            }
        } catch {
            response(.failure(.unspecifiedException("Failed to create placement: \(error.localizedDescription)")))
            return
        }
        
        BidMachineSdk.shared.token(placement: placement) { token in
            guard let token = token, !token.isEmpty else {
                response(.failure(.unspecifiedException("BidMachine has not provided bidding token")))
                return
            }
            response(.success(token))
        }
    }

    func collectBiddingToken(biddingTokenExtras: BidMachineAdUnitExtras, response: @escaping (Result<String, MediationError>) -> ()) {
        collectBiddingToken(auctionKey: nil, biddingTokenExtras: biddingTokenExtras, response: response)
    }

    func load(
        payload: BidMachineBiddingPayload,
        adUnitExtras: BidMachineAdUnitExtras,
        response: @escaping DemandProviderResponse
    ) {
        fatalError("BidMachineBiddingDemandProvider is not able to create ad object")
    }
}
