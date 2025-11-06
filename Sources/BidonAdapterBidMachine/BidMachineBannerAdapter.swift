import Foundation
import UIKit
import Bidon
import BidMachine

final class BidMachineBannerAdapter: NSObject {
    
    weak var delegate: BannerAdapterDelegate?
    
    private var bannerView: BidMachineBanner?
    private var adRequest: BidMachineBannerRequest?
    
    // MARK: - Private Methods
    
    private func createBannerRequest(format: BannerFormat, parameters: [String: Any]) -> BidMachineBannerRequest {
        let bannerSize: BidMachineBannerSize
        
        switch format {
        case .banner:
            bannerSize = .size320x50
        case .leaderboard:
            bannerSize = .size728x90
        case .mrec:
            bannerSize = .size300x250
        case .adaptive:
            bannerSize = .size320x50
        @unknown default:
            bannerSize = .size320x50
        }
        
        let request = BidMachineBannerRequest()
        request.size = bannerSize
        
        if let priceFloor = parameters["price_floor"] as? Double {
            request.priceFloor = NSNumber(value: priceFloor)
        }
        
        return request
    }
}

// MARK: - BannerAdapter Protocol

extension BidMachineBannerAdapter: BannerAdapter {
    
    func load(context: BannerAdapterContext) {
        let request = createBannerRequest(
            format: context.format,
            parameters: context.parameters
        )
        
        self.adRequest = request
        
        request.request { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success:
                self.loadBanner(with: request)
            case .failure(let error):
                self.delegate?.didFailToLoad(
                    adapter: self,
                    error: AdapterError.adLoadFailed(error.localizedDescription)
                )
            }
        }
    }
    
    func show(context: BannerAdapterPresentationContext) -> UIView? {
        return bannerView
    }
    
    private func loadBanner(with request: BidMachineBannerRequest) {
        let banner = BidMachineBanner()
        banner.delegate = self
        self.bannerView = banner
        
        banner.loadAd(with: request)
    }
}

// MARK: - BidMachineBannerDelegate

extension BidMachineBannerAdapter: BidMachineBannerDelegate {
    
    func bannerDidLoad(_ banner: BidMachineBanner) {
        delegate?.didLoad(adapter: self)
    }
    
    func banner(_ banner: BidMachineBanner, failedWithError error: Error) {
        delegate?.didFailToLoad(
            adapter: self,
            error: AdapterError.adLoadFailed(error.localizedDescription)
        )
    }
    
    func bannerDidPresent(_ banner: BidMachineBanner) {
        delegate?.didDisplay(adapter: self)
    }
    
    func bannerDidReceiveTap(_ banner: BidMachineBanner) {
        delegate?.didClick(adapter: self)
    }
    
    func bannerDidExpire(_ banner: BidMachineBanner) {
        // Handle banner expiration
    }
}
