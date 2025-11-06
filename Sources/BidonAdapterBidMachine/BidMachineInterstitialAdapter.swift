import Foundation
import UIKit
import Bidon
import BidMachine

final class BidMachineInterstitialAdapter: NSObject {
    
    weak var delegate: InterstitialAdapterDelegate?
    
    private var interstitial: BidMachineInterstitial?
    private var adRequest: BidMachineInterstitialRequest?
    
    // MARK: - Private Methods
    
    private func createInterstitialRequest(parameters: [String: Any]) -> BidMachineInterstitialRequest {
        let request = BidMachineInterstitialRequest()
        
        if let priceFloor = parameters["price_floor"] as? Double {
            request.priceFloor = NSNumber(value: priceFloor)
        }
        
        return request
    }
}

// MARK: - InterstitialAdapter Protocol

extension BidMachineInterstitialAdapter: InterstitialAdapter {
    
    func load(context: InterstitialAdapterContext) {
        let request = createInterstitialRequest(parameters: context.parameters)
        self.adRequest = request
        
        request.request { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success:
                self.loadInterstitial(with: request)
            case .failure(let error):
                self.delegate?.didFailToLoad(
                    adapter: self,
                    error: AdapterError.adLoadFailed(error.localizedDescription)
                )
            }
        }
    }
    
    func show(context: InterstitialAdapterPresentationContext) {
        guard let interstitial = interstitial,
              interstitial.canShow else {
            delegate?.didFailToShow(
                adapter: self,
                error: AdapterError.adLoadFailed("Interstitial not ready to show")
            )
            return
        }
        
        interstitial.present(fromRootViewController: context.viewController)
    }
    
    private func loadInterstitial(with request: BidMachineInterstitialRequest) {
        let interstitial = BidMachineInterstitial()
        interstitial.delegate = self
        self.interstitial = interstitial
        
        interstitial.loadAd(with: request)
    }
}

// MARK: - BidMachineInterstitialDelegate

extension BidMachineInterstitialAdapter: BidMachineInterstitialDelegate {
    
    func interstitialDidLoad(_ interstitial: BidMachineInterstitial) {
        delegate?.didLoad(adapter: self)
    }
    
    func interstitial(_ interstitial: BidMachineInterstitial, failedWithError error: Error) {
        delegate?.didFailToLoad(
            adapter: self,
            error: AdapterError.adLoadFailed(error.localizedDescription)
        )
    }
    
    func interstitialWillPresent(_ interstitial: BidMachineInterstitial) {
        delegate?.willPresent(adapter: self)
    }
    
    func interstitialDidPresent(_ interstitial: BidMachineInterstitial) {
        delegate?.didDisplay(adapter: self)
    }
    
    func interstitialDidReceiveTap(_ interstitial: BidMachineInterstitial) {
        delegate?.didClick(adapter: self)
    }
    
    func interstitialDidDismiss(_ interstitial: BidMachineInterstitial) {
        delegate?.didHide(adapter: self)
    }
    
    func interstitialDidExpire(_ interstitial: BidMachineInterstitial) {
        // Handle interstitial expiration
    }
}
