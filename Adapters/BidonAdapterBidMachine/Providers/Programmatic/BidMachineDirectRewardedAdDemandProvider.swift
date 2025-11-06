//
//  BidMachineRewardedAdDemandProvider.swift
//  BidonAdapterBidMachine
//
//  Created by Bidon Team on 10.02.2023.
//

import Foundation
import UIKit
import BidMachine
import Bidon


final class BidMachineDirectRewardedAdDemandProvider: BidMachineBaseDemandProvider<BidMachineRewarded>, DirectDemandProvider {
    weak var rewardDelegate: DemandProviderRewardDelegate?

    override var placementFormat: PlacementFormat { .rewarded }

    func load(
        pricefloor: Price,
        adUnitExtras: BidMachineAdUnitExtras,
        response: @escaping DemandProviderResponse
    ) {
        var parameters = adUnitExtras.customParameters ?? [String: String]()
        parameters["mediation_mode"] = "bidon"

        let placement: BidMachinePlacement
        do {
            placement = try BidMachineSdk.shared.placement(from: placementFormat) { builder in
                if let placementId = adUnitExtras.placement {
                    builder.withPlacementId(placementId)
                }
                builder.withCustomParameters(parameters)
            }
        } catch {
            response(.failure(.unspecifiedException("Failed to create placement: \(error.localizedDescription)")))
            return
        }

        let request = BidMachineSdk.shared.auctionRequest(placement: placement) { builder in
            builder.appendPriceFloor(pricefloor, UUID().uuidString)
        }

        BidMachineSdk.shared.rewarded(request: request) { [weak self] ad, error in
            guard let self = self else { return }

            guard let ad = ad, error == nil else {
                response(.failure(.noFill(error?.localizedDescription)))
                return
            }

            ad.controller = UIApplication.shared.bd.topViewcontroller
            ad.delegate = self

            self.response = response
            self.ad = ad

            ad.loadAd()
        }
    }

    override func didDismissAd(_ ad: BidMachineAdProtocol) {
        defer { super.didDismissAd(ad) }

        rewardDelegate?.provider(self, didReceiveReward: BidMachineEmptyReward())
    }
}


extension BidMachineDirectRewardedAdDemandProvider: RewardedAdDemandProvider {
    func show(
        ad: BidMachineAdDemand<BidMachineRewarded>,
        from viewController: UIViewController
    ) {
        guard ad.ad.canShow else {
            delegate?.provider(
                self,
                didFailToDisplayAd: ad,
                error: .invalidPresentationState
            )
            return
        }

        ad.ad.controller = viewController
        ad.ad.presentAd()
    }
}
