import Foundation
import UIKit
import Bidon
import BidMachine

final class BidMachineRewardedAdapter: NSObject {
    
    weak var delegate: RewardedAdapterDelegate?
    
    private var rewarded: BidMachineRewarded?
    private var adRequest: BidMachineRewardedRequest?
    
    // MARK: - Private Methods
    
    private func createRewardedRequest(parameters: [String: Any]) -> BidMachineRewardedRequest {
        let request = BidMachineRewardedRequest()
        
        if let priceFloor = parameters["price_floor"] as? Double {
            request.priceFloor = NSNumber(value: priceFloor)
        }
        
        return request
    }
}

// MARK: - RewardedAdapter Protocol

extension BidMachineRewardedAdapter: RewardedAdapter {
    
    func load(context: RewardedAdapterContext) {
        let request = createRewardedRequest(parameters: context.parameters)
        self.adRequest = request
        
        request.request { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success:
                self.loadRewarded(with: request)
            case .failure(let error):
                self.delegate?.didFailToLoad(
                    adapter: self,
                    error: AdapterError.adLoadFailed(error.localizedDescription)
                )
            }
        }
    }
    
    func show(context: RewardedAdapterPresentationContext) {
        guard let rewarded = rewarded,
              rewarded.canShow else {
            delegate?.didFailToShow(
                adapter: self,
                error: AdapterError.adLoadFailed("Rewarded ad not ready to show")
            )
            return
        }
        
        rewarded.present(fromRootViewController: context.viewController)
    }
    
    private func loadRewarded(with request: BidMachineRewardedRequest) {
        let rewarded = BidMachineRewarded()
        rewarded.delegate = self
        self.rewarded = rewarded
        
        rewarded.loadAd(with: request)
    }
}

// MARK: - BidMachineRewardedDelegate

extension BidMachineRewardedAdapter: BidMachineRewardedDelegate {
    
    func rewardedDidLoad(_ rewarded: BidMachineRewarded) {
        delegate?.didLoad(adapter: self)
    }
    
    func rewarded(_ rewarded: BidMachineRewarded, failedWithError error: Error) {
        delegate?.didFailToLoad(
            adapter: self,
            error: AdapterError.adLoadFailed(error.localizedDescription)
        )
    }
    
    func rewardedWillPresent(_ rewarded: BidMachineRewarded) {
        delegate?.willPresent(adapter: self)
    }
    
    func rewardedDidPresent(_ rewarded: BidMachineRewarded) {
        delegate?.didDisplay(adapter: self)
    }
    
    func rewardedDidReceiveTap(_ rewarded: BidMachineRewarded) {
        delegate?.didClick(adapter: self)
    }
    
    func rewardedDidFinish(_ rewarded: BidMachineRewarded) {
        let reward = Reward(label: "default", amount: 1)
        delegate?.didReceiveReward(adapter: self, reward: reward)
    }
    
    func rewardedDidDismiss(_ rewarded: BidMachineRewarded) {
        delegate?.didHide(adapter: self)
    }
    
    func rewardedDidExpire(_ rewarded: BidMachineRewarded) {
        // Handle rewarded expiration
    }
}
