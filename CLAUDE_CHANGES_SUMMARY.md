# AI-Generated Adapter Update

I received your message: '## Current Adapter Code Context

# Platform: ios

## File: Tests/Tests-Swift/Mocks/Models/TestBiddingToken.swift

```
//
//  TestBiddingToken.swift
//  Tests-Swift
//
//  Created by Stas Kochkin on 06.11.2023.
//

import Foundation


struct TestBiddingToken: Codable, Equatable {
    var token: String = UUID().uuidString
}


extension TestBiddingToken: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(token: value)
    }
}

```

## File: Tests/Tests-Swift/Mocks/Models/TestBiddingPayload.swift

```
//
//  TestBiddingPyload.swift
//  Tests-Swift
//
//  Created by Stas Kochkin on 06.11.2023.
//

import Foundation


struct TestBiddingPayload: Codable, Equatable {
    var payload: String = UUID().uuidString
}


extension TestBiddingPayload: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(payload: value)
    }
}

```

## File: Tests/Tests-Swift/Mocks/Models/TestAdUnitExtras.swift

```
//
//  TestAdUnitExtras.swift
//  Tests-Swift
//
//  Created by Stas Kochkin on 06.11.2023.
//

import Foundation


@testable import Bidon


//struct TestAdUnitExtras: Codable, Equatable {
//    var extras: String = UUID().uuidString
//    
//    enum CodingKeys: String, CodingKey {
//        case extras = "ext"
//    }
//}
//
//
//struct TestAdUnit: Codable, AdUnit {
//    typealias ExtrasType = TestAdUnitExtras
//    
//    enum CodingKeys: String, CodingKey {
//        case uid = "uid"
//        case demandId = "demandId"
//        case demandType = "bidType"
//        case label
//        case pricefloor
//        case extras = "ext"
//    }
//    
//    var uid: String
//    var demandId: String
//    var demandType: BidType
//    var label: String
//    var pricefloor: Price
//    var extras: TestAdUnitExtras
//    
//    func hash(into hasher: inout Hasher) {
//        hasher.combine(uid)
//    }
//}
//
//
//extension TestAdUnit {
//    init(
//        uid: String = UUID().uuidString,
//        demandId: String,
//        demandType: BidType,
//        label: String = "Test Ad Unit",
//        pricefloor: Price,
//        extras: String
//    ) {
//        self.uid = uid
//        self.demandId = demandId
//        self.demandType = demandType
//        self.label = label
//        self.pricefloor = pricefloor
//        self.extras = TestAdUnitExtras(extras: extras)
//    }
//    
//    var adUnit: AdUnitModel {
//        let encoder = JSONEncoder()
//        let decoder = JSONDecoder()
//    
//        let data = try! encoder.encode(self)
//        return try! decoder.decode(AdUnitModel.self, from: data)
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/AuctionRoundMock.swift

```
//
//  AuctionRoundMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 22.06.2023.
//

import Foundation

@testable import Bidon


struct AuctionRoundMock: AuctionRound {
    var id: String
    var timeout: TimeInterval
    var demands: [String]
    var bidding: [String]
}

```

## File: Tests/Tests-Swift/Mocks/Builders/NotificationRequestBuilderMock.swift

```
//
//  LossRequestBuilderMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 22.06.2023.
//

import Foundation

@testable import Bidon


//final class NotificationRequestBuilderMock: BaseRequestBuilder, NotificationRequestBuilder {
//    typealias Context = AdTypeContextMock
//    
//    var invokedAdaptersRepositoryGetter = false
//    var invokedAdaptersRepositoryGetterCount = 0
//    var stubbedAdaptersRepository: AdaptersRepository!
//
//    override var adaptersRepository: AdaptersRepository! {
//        invokedAdaptersRepositoryGetter = true
//        invokedAdaptersRepositoryGetterCount += 1
//        return stubbedAdaptersRepository
//    }
//
//    var invokedTestModeGetter = false
//    var invokedTestModeGetterCount = 0
//    var stubbedTestMode: Bool! = false
//
//    override var testMode: Bool {
//        invokedTestModeGetter = true
//        invokedTestModeGetterCount += 1
//        return stubbedTestMode
//    }
//
//    var invokedDeviceGetter = false
//    var invokedDeviceGetterCount = 0
//    var stubbedDevice: DeviceModel!
//
//    override var device: DeviceModel {
//        invokedDeviceGetter = true
//        invokedDeviceGetterCount += 1
//        return stubbedDevice
//    }
//
//    var invokedSessionGetter = false
//    var invokedSessionGetterCount = 0
//    var stubbedSession: SessionModel!
//
//    override var session: SessionModel {
//        invokedSessionGetter = true
//        invokedSessionGetterCount += 1
//        return stubbedSession
//    }
//
//    var invokedAppGetter = false
//    var invokedAppGetterCount = 0
//    var stubbedApp: AppModel!
//
//    override var app: AppModel {
//        invokedAppGetter = true
//        invokedAppGetterCount += 1
//        return stubbedApp
//    }
//
//    var invokedUserGetter = false
//    var invokedUserGetterCount = 0
//    var stubbedUser: UserModel!
//
//    override var user: UserModel {
//        invokedUserGetter = true
//        invokedUserGetterCount += 1
//        return stubbedUser
//    }
//
//    var invokedRegulationsGetter = false
//    var invokedRegulationsGetterCount = 0
//    var stubbedRegulations: RegulationsModel!
//
//    override var regulations: RegulationsModel {
//        invokedRegulationsGetter = true
//        invokedRegulationsGetterCount += 1
//        return stubbedRegulations
//    }
//
//    var invokedSegmentGetter = false
//    var invokedSegmentGetterCount = 0
//    var stubbedSegment: SegmentModel!
//
//    override var segment: SegmentModel {
//        invokedSegmentGetter = true
//        invokedSegmentGetterCount += 1
//        return stubbedSegment
//    }
//
//    var invokedEncodedExtGetter = false
//    var invokedEncodedExtGetterCount = 0
//    var stubbedEncodedExt: String!
//
//    override var encodedExt: String? {
//        invokedEncodedExtGetter = true
//        invokedEncodedExtGetterCount += 1
//        return stubbedEncodedExt
//    }
//
//    var invokedImpGetter = false
//    var invokedImpGetterCount = 0
//    var stubbedImp: ImpressionModel!
//
//    var imp: ImpressionModel {
//        invokedImpGetter = true
//        invokedImpGetterCount += 1
//        return stubbedImp
//    }
//
//    var invokedExternalWinnerGetter = false
//    var invokedExternalWinnerGetterCount = 0
//    var stubbedExternalWinner: NotificationRequest.ExternalWinner!
//
//    var externalWinner: NotificationRequest.ExternalWinner? {
//        invokedExternalWinnerGetter = true
//        invokedExternalWinnerGetterCount += 1
//        return stubbedExternalWinner
//    }
//
//    var invokedRouteGetter = false
//    var invokedRouteGetterCount = 0
//    var stubbedRoute: Route!
//
//    var route: Route {
//        invokedRouteGetter = true
//        invokedRouteGetterCount += 1
//        return stubbedRoute
//    }
//
//    var invokedWithAdaptersRepository = false
//    var invokedWithAdaptersRepositoryCount = 0
//    var invokedWithAdaptersRepositoryParameters: (adaptersRepository: AdaptersRepository, Void)?
//    var invokedWithAdaptersRepositoryParametersList = [(adaptersRepository: AdaptersRepository, Void)]()
//
//    override func withAdaptersRepository(_ adaptersRepository: AdaptersRepository) -> Self {
//        invokedWithAdaptersRepository = true
//        invokedWithAdaptersRepositoryCount += 1
//        invokedWithAdaptersRepositoryParameters = (adaptersRepository, ())
//        invokedWithAdaptersRepositoryParametersList.append((adaptersRepository, ()))
//        return self
//    }
//
//    var invokedWithEnvironmentRepository = false
//    var invokedWithEnvironmentRepositoryCount = 0
//    var invokedWithEnvironmentRepositoryParameters: (environmentRepository: EnvironmentRepository?, Void)?
//    var invokedWithEnvironmentRepositoryParametersList = [(environmentRepository: EnvironmentRepository?, Void)]()
//
//    override func withEnvironmentRepository(_ environmentRepository: EnvironmentRepository?) -> Self {
//        invokedWithEnvironmentRepository = true
//        invokedWithEnvironmentRepositoryCount += 1
//        invokedWithEnvironmentRepositoryParameters = (environmentRepository, ())
//        invokedWithEnvironmentRepositoryParametersList.append((environmentRepository, ()))
//        return self
//    }
//
//    var invokedWithExt = false
//    var invokedWithExtCount = 0
//    var invokedWithExtParameters: (ext: [[String: Any]], Void)?
//    var invokedWithExtParametersList = [(ext: [[String: Any]], Void)]()
//
//    override func withExt(_ ext: [String: Any] ...) -> Self {
//        invokedWithExt = true
//        invokedWithExtCount += 1
//        invokedWithExtParameters = (ext, ())
//        invokedWithExtParametersList.append((ext, ()))
//        return self
//    }
//
//    var invokedWithTestMode = false
//    var invokedWithTestModeCount = 0
//    var invokedWithTestModeParameters: (testMode: Bool, Void)?
//    var invokedWithTestModeParametersList = [(testMode: Bool, Void)]()
//
//    override func withTestMode(_ testMode: Bool) -> Self {
//        invokedWithTestMode = true
//        invokedWithTestModeCount += 1
//        invokedWithTestModeParameters = (testMode, ())
//        invokedWithTestModeParametersList.append((testMode, ()))
//        return self
//    }
//
//    var invokedWithImpression = false
//    var invokedWithImpressionCount = 0
//    var invokedWithImpressionParameters: (impression: Impression, Void)?
//    var invokedWithImpressionParametersList = [(impression: Impression, Void)]()
//
//    func withImpression(_ impression: Impression) -> Self {
//        invokedWithImpression = true
//        invokedWithImpressionCount += 1
//        invokedWithImpressionParameters = (impression, ())
//        invokedWithImpressionParametersList.append((impression, ()))
//        return self
//    }
//
//    var invokedWithRoute = false
//    var invokedWithRouteCount = 0
//    var invokedWithRouteParameters: (route: Route, Void)?
//    var invokedWithRouteParametersList = [(route: Route, Void)]()
//
//    func withRoute(_ route: Route) -> Self {
//        invokedWithRoute = true
//        invokedWithRouteCount += 1
//        invokedWithRouteParameters = (route, ())
//        invokedWithRouteParametersList.append((route, ()))
//        return self
//    }
//
//    var invokedWithExternalWinner = false
//    var invokedWithExternalWinnerCount = 0
//    var invokedWithExternalWinnerParameters: (demandId: String, price: Price)?
//    var invokedWithExternalWinnerParametersList = [(demandId: String, price: Price)]()
//
//    func withExternalWinner(demandId: String, price: Price) -> Self {
//        invokedWithExternalWinner = true
//        invokedWithExternalWinnerCount += 1
//        invokedWithExternalWinnerParameters = (demandId, price)
//        invokedWithExternalWinnerParametersList.append((demandId, price))
//        return self
//    }
//
//    var invokedWithAdTypeContext = false
//    var invokedWithAdTypeContextCount = 0
//    var invokedWithAdTypeContextParameters: (context: Context, Void)?
//    var invokedWithAdTypeContextParametersList = [(context: Context, Void)]()
//
//    func withAdTypeContext(_ context: Context) -> Self {
//        invokedWithAdTypeContext = true
//        invokedWithAdTypeContextCount += 1
//        invokedWithAdTypeContextParameters = (context, ())
//        invokedWithAdTypeContextParametersList.append((context, ()))
//        return self
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/Builders/StatisticRequestBuilderMock.swift

```
//
//  StatisticRequestBuilderMock.swift
//  Tests-Swift
//
//  Created by Stas Kochkin on 30.11.2023.
//

import Foundation

@testable import Bidon


//final class StatisticBuilderMock: BaseStatisticRequestBuilder<AdTypeContextMock> {
//    override func transform<T>(report: T) -> EncodableAuctionReportModel where T : AuctionReport {
//        return EncodableAuctionReportModel(report: report)
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/Builders/AuctionRequestBuilderMock.swift

```
//
//  AuctionRequestBuilderMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 22.06.2023.
//

import Foundation

@testable import Bidon


//final class AuctionRequestBuilderMock: BaseRequestBuilder, AuctionRequestBuilder {
//    typealias Context = AdTypeContextMock
//
//    var invokedAdaptersRepositoryGetter = false
//    var invokedAdaptersRepositoryGetterCount = 0
//    var stubbedAdaptersRepository: AdaptersRepository!
//
//    override var adaptersRepository: AdaptersRepository! {
//        invokedAdaptersRepositoryGetter = true
//        invokedAdaptersRepositoryGetterCount += 1
//        return stubbedAdaptersRepository
//    }
//
//    var invokedTestModeGetter = false
//    var invokedTestModeGetterCount = 0
//    var stubbedTestMode: Bool! = false
//
//    override var testMode: Bool {
//        invokedTestModeGetter = true
//        invokedTestModeGetterCount += 1
//        return stubbedTestMode
//    }
//
//    var invokedDeviceGetter = false
//    var invokedDeviceGetterCount = 0
//    var stubbedDevice: DeviceModel!
//
//    override var device: DeviceModel {
//        invokedDeviceGetter = true
//        invokedDeviceGetterCount += 1
//        return stubbedDevice
//    }
//
//    var invokedSessionGetter = false
//    var invokedSessionGetterCount = 0
//    var stubbedSession: SessionModel!
//
//    override var session: SessionModel {
//        invokedSessionGetter = true
//        invokedSessionGetterCount += 1
//        return stubbedSession
//    }
//
//    var invokedAppGetter = false
//    var invokedAppGetterCount = 0
//    var stubbedApp: AppModel!
//
//    override var app: AppModel {
//        invokedAppGetter = true
//        invokedAppGetterCount += 1
//        return stubbedApp
//    }
//
//    var invokedUserGetter = false
//    var invokedUserGetterCount = 0
//    var stubbedUser: UserModel!
//
//    override var user: UserModel {
//        invokedUserGetter = true
//        invokedUserGetterCount += 1
//        return stubbedUser
//    }
//
//    var invokedRegulationsGetter = false
//    var invokedRegulationsGetterCount = 0
//    var stubbedRegulations: RegulationsModel!
//
//    override var regulations: RegulationsModel {
//        invokedRegulationsGetter = true
//        invokedRegulationsGetterCount += 1
//        return stubbedRegulations
//    }
//
//    var invokedSegmentGetter = false
//    var invokedSegmentGetterCount = 0
//    var stubbedSegment: SegmentModel!
//
//    override var segment: SegmentModel {
//        invokedSegmentGetter = true
//        invokedSegmentGetterCount += 1
//        return stubbedSegment
//    }
//
//    var invokedEncodedExtGetter = false
//    var invokedEncodedExtGetterCount = 0
//    var stubbedEncodedExt: String!
//
//    override var encodedExt: String? {
//        invokedEncodedExtGetter = true
//        invokedEncodedExtGetterCount += 1
//        return stubbedEncodedExt
//    }
//
//    var invokedAdObjectGetter = false
//    var invokedAdObjectGetterCount = 0
//    var stubbedAdObject: AuctionRequestAdObject!
//
//    var adObject: AuctionRequestAdObject {
//        invokedAdObjectGetter = true
//        invokedAdObjectGetterCount += 1
//        return stubbedAdObject
//    }
//
//    var invokedAdaptersGetter = false
//    var invokedAdaptersGetterCount = 0
//    var stubbedAdapters: AdaptersInfo!
//
//    var adapters: AdaptersInfo {
//        invokedAdaptersGetter = true
//        invokedAdaptersGetterCount += 1
//        return stubbedAdapters
//    }
//
//    var invokedAdTypeGetter = false
//    var invokedAdTypeGetterCount = 0
//    var stubbedAdType: AdType!
//
//    var adType: AdType {
//        invokedAdTypeGetter = true
//        invokedAdTypeGetterCount += 1
//        return stubbedAdType
//    }
//
//    var invokedPricefloorGetter = false
//    var invokedPricefloorGetterCount = 0
//    var stubbedPricefloor: Price!
//
//    var pricefloor: Price {
//        invokedPricefloorGetter = true
//        invokedPricefloorGetterCount += 1
//        return stubbedPricefloor
//    }
//
//    var invokedWithAdaptersRepository = false
//    var invokedWithAdaptersRepositoryCount = 0
//    var invokedWithAdaptersRepositoryParameters: (adaptersRepository: AdaptersRepository, Void)?
//    var invokedWithAdaptersRepositoryParametersList = [(adaptersRepository: AdaptersRepository, Void)]()
//
//    override func withAdaptersRepository(_ adaptersRepository: AdaptersRepository) -> Self {
//        invokedWithAdaptersRepository = true
//        invokedWithAdaptersRepositoryCount += 1
//        invokedWithAdaptersRepositoryParameters = (adaptersRepository, ())
//        invokedWithAdaptersRepositoryParametersList.append((adaptersRepository, ()))
//        return self
//    }
//
//    var invokedWithEnvironmentRepository = false
//    var invokedWithEnvironmentRepositoryCount = 0
//    var invokedWithEnvironmentRepositoryParameters: (environmentRepository: EnvironmentRepository?, Void)?
//    var invokedWithEnvironmentRepositoryParametersList = [(environmentRepository: EnvironmentRepository?, Void)]()
//
//    override func withEnvironmentRepository(_ environmentRepository: EnvironmentRepository?) -> Self {
//        invokedWithEnvironmentRepository = true
//        invokedWithEnvironmentRepositoryCount += 1
//        invokedWithEnvironmentRepositoryParameters = (environmentRepository, ())
//        invokedWithEnvironmentRepositoryParametersList.append((environmentRepository, ()))
//        return self
//    }
//
//    var invokedWithExt = false
//    var invokedWithExtCount = 0
//    var invokedWithExtParameters: (ext: [[String: Any]], Void)?
//    var invokedWithExtParametersList = [(ext: [[String: Any]], Void)]()
//
//    override func withExt(_ ext: [String: Any] ...) -> Self {
//        invokedWithExt = true
//        invokedWithExtCount += 1
//        invokedWithExtParameters = (ext, ())
//        invokedWithExtParametersList.append((ext, ()))
//        return self
//    }
//
//    var invokedWithTestMode = false
//    var invokedWithTestModeCount = 0
//    var invokedWithTestModeParameters: (testMode: Bool, Void)?
//    var invokedWithTestModeParametersList = [(testMode: Bool, Void)]()
//
//    override func withTestMode(_ testMode: Bool) -> Self {
//        invokedWithTestMode = true
//        invokedWithTestModeCount += 1
//        invokedWithTestModeParameters = (testMode, ())
//        invokedWithTestModeParametersList.append((testMode, ()))
//        return self
//    }
//
//    var invokedWithPlacement = false
//    var invokedWithPlacementCount = 0
//    var invokedWithPlacementParameters: (placement: String, Void)?
//    var invokedWithPlacementParametersList = [(placement: String, Void)]()
//
//    func withPlacement(_ placement: String) -> Self {
//        invokedWithPlacement = true
//        invokedWithPlacementCount += 1
//        invokedWithPlacementParameters = (placement, ())
//        invokedWithPlacementParametersList.append((placement, ()))
//        return self
//    }
//
//    var invokedWithAuctionId = false
//    var invokedWithAuctionIdCount = 0
//    var invokedWithAuctionIdParameters: (auctionId: String, Void)?
//    var invokedWithAuctionIdParametersList = [(auctionId: String, Void)]()
//
//    func withAuctionId(_ auctionId: String) -> Self {
//        invokedWithAuctionId = true
//        invokedWithAuctionIdCount += 1
//        invokedWithAuctionIdParameters = (auctionId, ())
//        invokedWithAuctionIdParametersList.append((auctionId, ()))
//        return self
//    }
//
//    var invokedWithPricefloor = false
//    var invokedWithPricefloorCount = 0
//    var invokedWithPricefloorParameters: (pricefloor: Price, Void)?
//    var invokedWithPricefloorParametersList = [(pricefloor: Price, Void)]()
//
//    func withPricefloor(_ pricefloor: Price) -> Self {
//        invokedWithPricefloor = true
//        invokedWithPricefloorCount += 1
//        invokedWithPricefloorParameters = (pricefloor, ())
//        invokedWithPricefloorParametersList.append((pricefloor, ()))
//        return self
//    }
//
//    var invokedWithAdTypeContext = false
//    var invokedWithAdTypeContextCount = 0
//    var invokedWithAdTypeContextParameters: (context: Context, Void)?
//    var invokedWithAdTypeContextParametersList = [(context: Context, Void)]()
//
//    func withAdTypeContext(_ context: Context) -> Self {
//        invokedWithAdTypeContext = true
//        invokedWithAdTypeContextCount += 1
//        invokedWithAdTypeContextParameters = (context, ())
//        invokedWithAdTypeContextParametersList.append((context, ()))
//        return self
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/Builders/ImpressionRequestBuilderMock.swift

```
//
//  ImpressionRequestBuilderMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 22.06.2023.
//

import Foundation

@testable import Bidon


//final class ImpressionRequestBuilderMock: BaseRequestBuilder, ImpressionRequestBuilder {
//    typealias Context = AdTypeContextMock
//    
//    var invokedAdaptersRepositoryGetter = false
//    var invokedAdaptersRepositoryGetterCount = 0
//    var stubbedAdaptersRepository: AdaptersRepository!
//
//    override var adaptersRepository: AdaptersRepository! {
//        invokedAdaptersRepositoryGetter = true
//        invokedAdaptersRepositoryGetterCount += 1
//        return stubbedAdaptersRepository
//    }
//
//    var invokedTestModeGetter = false
//    var invokedTestModeGetterCount = 0
//    var stubbedTestMode: Bool! = false
//
//    override var testMode: Bool {
//        invokedTestModeGetter = true
//        invokedTestModeGetterCount += 1
//        return stubbedTestMode
//    }
//
//    var invokedDeviceGetter = false
//    var invokedDeviceGetterCount = 0
//    var stubbedDevice: DeviceModel!
//
//    override var device: DeviceModel {
//        invokedDeviceGetter = true
//        invokedDeviceGetterCount += 1
//        return stubbedDevice
//    }
//
//    var invokedSessionGetter = false
//    var invokedSessionGetterCount = 0
//    var stubbedSession: SessionModel!
//
//    override var session: SessionModel {
//        invokedSessionGetter = true
//        invokedSessionGetterCount += 1
//        return stubbedSession
//    }
//
//    var invokedAppGetter = false
//    var invokedAppGetterCount = 0
//    var stubbedApp: AppModel!
//
//    override var app: AppModel {
//        invokedAppGetter = true
//        invokedAppGetterCount += 1
//        return stubbedApp
//    }
//
//    var invokedUserGetter = false
//    var invokedUserGetterCount = 0
//    var stubbedUser: UserModel!
//
//    override var user: UserModel {
//        invokedUserGetter = true
//        invokedUserGetterCount += 1
//        return stubbedUser
//    }
//
//    var invokedRegulationsGetter = false
//    var invokedRegulationsGetterCount = 0
//    var stubbedRegulations: RegulationsModel!
//
//    override var regulations: RegulationsModel {
//        invokedRegulationsGetter = true
//        invokedRegulationsGetterCount += 1
//        return stubbedRegulations
//    }
//
//    var invokedSegmentGetter = false
//    var invokedSegmentGetterCount = 0
//    var stubbedSegment: SegmentModel!
//
//    override var segment: SegmentModel {
//        invokedSegmentGetter = true
//        invokedSegmentGetterCount += 1
//        return stubbedSegment
//    }
//
//    var invokedEncodedExtGetter = false
//    var invokedEncodedExtGetterCount = 0
//    var stubbedEncodedExt: String!
//
//    override var encodedExt: String? {
//        invokedEncodedExtGetter = true
//        invokedEncodedExtGetterCount += 1
//        return stubbedEncodedExt
//    }
//
//    var invokedImpGetter = false
//    var invokedImpGetterCount = 0
//    var stubbedImp: ImpressionModel!
//
//    var imp: ImpressionModel {
//        invokedImpGetter = true
//        invokedImpGetterCount += 1
//        return stubbedImp
//    }
//
//    var invokedRouteGetter = false
//    var invokedRouteGetterCount = 0
//    var stubbedRoute: Route!
//
//    var route: Route {
//        invokedRouteGetter = true
//        invokedRouteGetterCount += 1
//        return stubbedRoute
//    }
//
//    var invokedWithAdaptersRepository = false
//    var invokedWithAdaptersRepositoryCount = 0
//    var invokedWithAdaptersRepositoryParameters: (adaptersRepository: AdaptersRepository, Void)?
//    var invokedWithAdaptersRepositoryParametersList = [(adaptersRepository: AdaptersRepository, Void)]()
//
//    override func withAdaptersRepository(_ adaptersRepository: AdaptersRepository) -> Self {
//        invokedWithAdaptersRepository = true
//        invokedWithAdaptersRepositoryCount += 1
//        invokedWithAdaptersRepositoryParameters = (adaptersRepository, ())
//        invokedWithAdaptersRepositoryParametersList.append((adaptersRepository, ()))
//        return self
//    }
//
//    var invokedWithEnvironmentRepository = false
//    var invokedWithEnvironmentRepositoryCount = 0
//    var invokedWithEnvironmentRepositoryParameters: (environmentRepository: EnvironmentRepository?, Void)?
//    var invokedWithEnvironmentRepositoryParametersList = [(environmentRepository: EnvironmentRepository?, Void)]()
//
//    override func withEnvironmentRepository(_ environmentRepository: EnvironmentRepository?) -> Self {
//        invokedWithEnvironmentRepository = true
//        invokedWithEnvironmentRepositoryCount += 1
//        invokedWithEnvironmentRepositoryParameters = (environmentRepository, ())
//        invokedWithEnvironmentRepositoryParametersList.append((environmentRepository, ()))
//        return self
//    }
//
//    var invokedWithExt = false
//    var invokedWithExtCount = 0
//    var invokedWithExtParameters: (ext: [[String: Any]], Void)?
//    var invokedWithExtParametersList = [(ext: [[String: Any]], Void)]()
//
//    override func withExt(_ ext: [String: Any] ...) -> Self {
//        invokedWithExt = true
//        invokedWithExtCount += 1
//        invokedWithExtParameters = (ext, ())
//        invokedWithExtParametersList.append((ext, ()))
//        return self
//    }
//
//    var invokedWithTestMode = false
//    var invokedWithTestModeCount = 0
//    var invokedWithTestModeParameters: (testMode: Bool, Void)?
//    var invokedWithTestModeParametersList = [(testMode: Bool, Void)]()
//
//    override func withTestMode(_ testMode: Bool) -> Self {
//        invokedWithTestMode = true
//        invokedWithTestModeCount += 1
//        invokedWithTestModeParameters = (testMode, ())
//        invokedWithTestModeParametersList.append((testMode, ()))
//        return self
//    }
//
//    var invokedWithImpression = false
//    var invokedWithImpressionCount = 0
//    var invokedWithImpressionParameters: (impression: Impression, Void)?
//    var invokedWithImpressionParametersList = [(impression: Impression, Void)]()
//
//    func withImpression(_ impression: Impression) -> Self {
//        invokedWithImpression = true
//        invokedWithImpressionCount += 1
//        invokedWithImpressionParameters = (impression, ())
//        invokedWithImpressionParametersList.append((impression, ()))
//        return self
//    }
//
//    var invokedWithPath = false
//    var invokedWithPathCount = 0
//    var invokedWithPathParameters: (path: Route, Void)?
//    var invokedWithPathParametersList = [(path: Route, Void)]()
//
//    func withPath(_ path: Route) -> Self {
//        invokedWithPath = true
//        invokedWithPathCount += 1
//        invokedWithPathParameters = (path, ())
//        invokedWithPathParametersList.append((path, ()))
//        return self
//    }
//
//    var invokedWithAdTypeContext = false
//    var invokedWithAdTypeContextCount = 0
//    var invokedWithAdTypeContextParameters: (context: Context, Void)?
//    var invokedWithAdTypeContextParametersList = [(context: Context, Void)]()
//
//    func withAdTypeContext(_ context: Context) -> Self {
//        invokedWithAdTypeContext = true
//        invokedWithAdTypeContextCount += 1
//        invokedWithAdTypeContextParameters = (context, ())
//        invokedWithAdTypeContextParametersList.append((context, ()))
//        return self
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/Builders/BidRequestBuilderMock.swift

```
//
//  BidRequestBuilderMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 22.06.2023.
//

import Foundation

@testable import Bidon


//final class BidRequestBuilderMock: BaseRequestBuilder, BidRequestBuilder {
//    typealias Context = AdTypeContextMock
//    
//    var invokedAdaptersRepositoryGetter = false
//    var invokedAdaptersRepositoryGetterCount = 0
//    var stubbedAdaptersRepository: AdaptersRepository!
//
//    override var adaptersRepository: AdaptersRepository! {
//        invokedAdaptersRepositoryGetter = true
//        invokedAdaptersRepositoryGetterCount += 1
//        return stubbedAdaptersRepository
//    }
//
//    var invokedTestModeGetter = false
//    var invokedTestModeGetterCount = 0
//    var stubbedTestMode: Bool! = false
//
//    override var testMode: Bool {
//        invokedTestModeGetter = true
//        invokedTestModeGetterCount += 1
//        return stubbedTestMode
//    }
//
//    var invokedDeviceGetter = false
//    var invokedDeviceGetterCount = 0
//    var stubbedDevice: DeviceModel!
//
//    override var device: DeviceModel {
//        invokedDeviceGetter = true
//        invokedDeviceGetterCount += 1
//        return stubbedDevice
//    }
//
//    var invokedSessionGetter = false
//    var invokedSessionGetterCount = 0
//    var stubbedSession: SessionModel!
//
//    override var session: SessionModel {
//        invokedSessionGetter = true
//        invokedSessionGetterCount += 1
//        return stubbedSession
//    }
//
//    var invokedAppGetter = false
//    var invokedAppGetterCount = 0
//    var stubbedApp: AppModel!
//
//    override var app: AppModel {
//        invokedAppGetter = true
//        invokedAppGetterCount += 1
//        return stubbedApp
//    }
//
//    var invokedUserGetter = false
//    var invokedUserGetterCount = 0
//    var stubbedUser: UserModel!
//
//    override var user: UserModel {
//        invokedUserGetter = true
//        invokedUserGetterCount += 1
//        return stubbedUser
//    }
//
//    var invokedRegulationsGetter = false
//    var invokedRegulationsGetterCount = 0
//    var stubbedRegulations: RegulationsModel!
//
//    override var regulations: RegulationsModel {
//        invokedRegulationsGetter = true
//        invokedRegulationsGetterCount += 1
//        return stubbedRegulations
//    }
//
//    var invokedSegmentGetter = false
//    var invokedSegmentGetterCount = 0
//    var stubbedSegment: SegmentModel!
//
//    override var segment: SegmentModel {
//        invokedSegmentGetter = true
//        invokedSegmentGetterCount += 1
//        return stubbedSegment
//    }
//
//    var invokedEncodedExtGetter = false
//    var invokedEncodedExtGetterCount = 0
//    var stubbedEncodedExt: String!
//
//    override var encodedExt: String? {
//        invokedEncodedExtGetter = true
//        invokedEncodedExtGetterCount += 1
//        return stubbedEncodedExt
//    }
//
//    var invokedImpGetter = false
//    var invokedImpGetterCount = 0
//    var stubbedImp: BidRequestImp!
//
//    var imp: BidRequestImp {
//        invokedImpGetter = true
//        invokedImpGetterCount += 1
//        return stubbedImp
//    }
//
//    var invokedAdTypeGetter = false
//    var invokedAdTypeGetterCount = 0
//    var stubbedAdType: AdType!
//
//    var adType: AdType {
//        invokedAdTypeGetter = true
//        invokedAdTypeGetterCount += 1
//        return stubbedAdType
//    }
//
//    var invokedAdaptersGetter = false
//    var invokedAdaptersGetterCount = 0
//    var stubbedAdapters: AdaptersInfo!
//
//    var adapters: AdaptersInfo {
//        invokedAdaptersGetter = true
//        invokedAdaptersGetterCount += 1
//        return stubbedAdapters
//    }
//
//    var invokedWithAdaptersRepository = false
//    var invokedWithAdaptersRepositoryCount = 0
//    var invokedWithAdaptersRepositoryParameters: (adaptersRepository: AdaptersRepository, Void)?
//    var invokedWithAdaptersRepositoryParametersList = [(adaptersRepository: AdaptersRepository, Void)]()
//
//    override func withAdaptersRepository(_ adaptersRepository: AdaptersRepository) -> Self {
//        invokedWithAdaptersRepository = true
//        invokedWithAdaptersRepositoryCount += 1
//        invokedWithAdaptersRepositoryParameters = (adaptersRepository, ())
//        invokedWithAdaptersRepositoryParametersList.append((adaptersRepository, ()))
//        return self
//    }
//
//    var invokedWithEnvironmentRepository = false
//    var invokedWithEnvironmentRepositoryCount = 0
//    var invokedWithEnvironmentRepositoryParameters: (environmentRepository: EnvironmentRepository?, Void)?
//    var invokedWithEnvironmentRepositoryParametersList = [(environmentRepository: EnvironmentRepository?, Void)]()
//
//    override func withEnvironmentRepository(_ environmentRepository: EnvironmentRepository?) -> Self {
//        invokedWithEnvironmentRepository = true
//        invokedWithEnvironmentRepositoryCount += 1
//        invokedWithEnvironmentRepositoryParameters = (environmentRepository, ())
//        invokedWithEnvironmentRepositoryParametersList.append((environmentRepository, ()))
//        return self
//    }
//
//    var invokedWithExt = false
//    var invokedWithExtCount = 0
//    var invokedWithExtParameters: (ext: [[String: Any]], Void)?
//    var invokedWithExtParametersList = [(ext: [[String: Any]], Void)]()
//
//    override func withExt(_ ext: [String: Any] ...) -> Self {
//        invokedWithExt = true
//        invokedWithExtCount += 1
//        invokedWithExtParameters = (ext, ())
//        invokedWithExtParametersList.append((ext, ()))
//        return self
//    }
//
//    var invokedWithTestMode = false
//    var invokedWithTestModeCount = 0
//    var invokedWithTestModeParameters: (testMode: Bool, Void)?
//    var invokedWithTestModeParametersList = [(testMode: Bool, Void)]()
//
//    override func withTestMode(_ testMode: Bool) -> Self {
//        invokedWithTestMode = true
//        invokedWithTestModeCount += 1
//        invokedWithTestModeParameters = (testMode, ())
//        invokedWithTestModeParametersList.append((testMode, ()))
//        return self
//    }
//
//    var invokedWithBiddingTokens = false
//    var invokedWithBiddingTokensCount = 0
//    var invokedWithBiddingTokensParameters: (tokens: [BiddingDemandToken], Void)?
//    var invokedWithBiddingTokensParametersList = [(tokens: [BiddingDemandToken], Void)]()
//
//    func withBiddingTokens(_ tokens: [BiddingDemandToken]) -> Self {
//        invokedWithBiddingTokens = true
//        invokedWithBiddingTokensCount += 1
//        invokedWithBiddingTokensParameters = (tokens, ())
//        invokedWithBiddingTokensParametersList.append((tokens, ()))
//        
//        return self
//    }
//
//    var invokedWithBidfloor = false
//    var invokedWithBidfloorCount = 0
//    var invokedWithBidfloorParameters: (bidfloor: Price, Void)?
//    var invokedWithBidfloorParametersList = [(bidfloor: Price, Void)]()
//
//    func withBidfloor(_ bidfloor: Price) -> Self {
//        invokedWithBidfloor = true
//        invokedWithBidfloorCount += 1
//        invokedWithBidfloorParameters = (bidfloor, ())
//        invokedWithBidfloorParametersList.append((bidfloor, ()))
//        return self
//    }
//
//    var invokedWithAuctionId = false
//    var invokedWithAuctionIdCount = 0
//    var invokedWithAuctionIdParameters: (auctionId: String, Void)?
//    var invokedWithAuctionIdParametersList = [(auctionId: String, Void)]()
//
//    func withAuctionId(_ auctionId: String) -> Self {
//        invokedWithAuctionId = true
//        invokedWithAuctionIdCount += 1
//        invokedWithAuctionIdParameters = (auctionId, ())
//        invokedWithAuctionIdParametersList.append((auctionId, ()))
//        return self
//    }
//
//    var invokedWithRoundId = false
//    var invokedWithRoundIdCount = 0
//    var invokedWithRoundIdParameters: (roundId: String, Void)?
//    var invokedWithRoundIdParametersList = [(roundId: String, Void)]()
//
//    func withRoundId(_ roundId: String) -> Self {
//        invokedWithRoundId = true
//        invokedWithRoundIdCount += 1
//        invokedWithRoundIdParameters = (roundId, ())
//        invokedWithRoundIdParametersList.append((roundId, ()))
//        return self
//    }
//
//    var invokedWithAuctionConfigurationId = false
//    var invokedWithAuctionConfigurationIdCount = 0
//    var invokedWithAuctionConfigurationIdParameters: (auctionConfigurationId: Int, Void)?
//    var invokedWithAuctionConfigurationIdParametersList = [(auctionConfigurationId: Int, Void)]()
//
//    func withAuctionConfigurationId(_ auctionConfigurationId: Int) -> Self {
//        invokedWithAuctionConfigurationId = true
//        invokedWithAuctionConfigurationIdCount += 1
//        invokedWithAuctionConfigurationIdParameters = (auctionConfigurationId, ())
//        invokedWithAuctionConfigurationIdParametersList.append((auctionConfigurationId, ()))
//        return self
//    }
//    
//    var invokedWithAuctionConfigurationUid = false
//    var invokedWithAuctionConfigurationUidCount = 0
//    var invokedWithAuctionConfigurationUidParameters: (auctionConfigurationUid: String, Void)?
//    var invokedWithAuctionConfigurationUidParametersList = [(auctionConfigurationUid: String, Void)]()
//
//    func withAuctionConfigurationUid(_ auctionConfigurationUid: String) -> Self {
//        invokedWithAuctionConfigurationUid = true
//        invokedWithAuctionConfigurationUidCount += 1
//        invokedWithAuctionConfigurationUidParameters = (auctionConfigurationUid, ())
//        invokedWithAuctionConfigurationUidParametersList.append((auctionConfigurationUid, ()))
//        return self
//    }
//
//    var invokedWithAdTypeContext = false
//    var invokedWithAdTypeContextCount = 0
//    var invokedWithAdTypeContextParameters: (context: Context, Void)?
//    var invokedWithAdTypeContextParametersList = [(context: Context, Void)]()
//
//    func withAdTypeContext(_ context: Context) -> Self {
//        invokedWithAdTypeContext = true
//        invokedWithAdTypeContextCount += 1
//        invokedWithAdTypeContextParameters = (context, ())
//        invokedWithAdTypeContextParametersList.append((context, ()))
//        return self
//    }
//
//    var invokedWithAdapters = false
//    var invokedWithAdaptersCount = 0
//    var invokedWithAdaptersParameters: (adapters: [Adapter], Void)?
//    var invokedWithAdaptersParametersList = [(adapters: [Adapter], Void)]()
//
//    func withAdapters(_ adapters: [Adapter]) -> Self {
//        invokedWithAdapters = true
//        invokedWithAdaptersCount += 1
//        invokedWithAdaptersParameters = (adapters, ())
//        invokedWithAdaptersParametersList.append((adapters, ()))
//        return self
//    }
//    
//    func biddingToken(for demandId: String) -> TestBiddingToken? {
//        let token = invokedWithBiddingTokensParameters?.tokens.first { $0.demandId == demandId }
//        return token?.token as? TestBiddingToken
//    }
//    
//    var tokensCount: Int {
//        invokedWithBiddingTokensParameters?.tokens.count ?? 0
//    }
//}

```

## File: Tests/Tests-Swift/Mocks/NetworkManagerMock.swift

```
//
//  NetworkManagerMock.swift
//  Tests-Swift
//
//  Created by Bidon Team on 03.07.2023.
//

import Foundation
import XCTest

@testable import Bidon


final class NetworkManagerMockProxy: NetworkManager {
    var HTTPHeaders: [String: String] = [:]

    var baseURL: String = ""

    private var mocks: [NetworkManager] = []

    func perform<T>(
        request: T,
        completion: @escaping Completion<T>
    ) where T: Request {
        guard let mock = mocks.compactMap({ $0 as? NetworkManagerMock<T> }).first else {
            XCTAssertTrue(false, "NetworkManagerMock for request \(request) is stubbed" )
            return
        }

        mock.perform(
            request: request,
            completion: completion
        )
    }

    func stub<T: Request>(
        _ request: T,
        result: Result<T.ResponseBody, HTTPTask.HTTPError>
    ) {
        let mock = NetworkManagerMock<T>()
        mock.stubbedPerform = { _request, completion in
            XCTAssertEqual(request, _request, "Recieved request doesn't match expected")
            completion(result)
        }

        mocks.append(mock)
    }
}


final class NetworkManagerMock<RequestType: Request>: NetworkManager {
    var invokedBaseURLSetter = false
    var invokedBaseURLSetterCount = 0
    var invokedBaseURL: String?
    var invokedBaseURLList = [String]()
    var invokedBaseURLGetter = false
    var invokedBaseURLGetterCount = 0
    var stubbedBaseURL: String! = ""

    var baseURL: String {
        set {
            invokedBaseURLSetter = true
            invokedBaseURLSetterCount += 1
            invokedBaseURL = newValue
            invokedBaseURLList.append(newValue)
        }
        get {
            invokedBaseURLGetter = true
            invokedBaseURLGetterCount += 1
            return stubbedBaseURL
        }
    }

    var invokedHTTPHeadersSetter = false
    var invokedHTTPHeadersSetterCount = 0
    var invokedHTTPHeaders: [String: String]?
    var invokedHTTPHeadersList = [[String: String]]()
    var invokedHTTPHeadersGetter = false
    var invokedHTTPHeadersGetterCount = 0
    var stubbedHTTPHeaders: [String: String]! = [:]

    var HTTPHeaders: [String: String] {
        set {
            invokedHTTPHeadersSetter = true
            invokedHTTPHeadersSetterCount += 1
            invokedHTTPHeaders = newValue
            invokedHTTPHeadersList.append(newValue)
        }
        get {
            invokedHTTPHeadersGetter = true
            invokedHTTPHeadersGetterCount += 1
            return stubbedHTTPHeaders
        }
    }

    var invokedPerform = false
    var invokedPerformCount = 0
    var stubbedPerform: ((RequestType, Completion<RequestType>) -> ())?

    func perform<T: Request>(
        request: T,
        completion: @escaping Completion<T>
    ) {
        invokedPerform = true
        invokedPerformCount += 1
        guard
            let request = request as? RequestType,
            let completion = completion as? Completion<RequestType>
        else {
            XCTAssertTrue(false, "NetworkManagerMock received request has invalid type")
            return
        }

        stubbedPerform?(request, completion)
    }
}

```



## Task

Based on the API changes above, generate the necessary code changes to update this adapter. Please provide:
1. A summary of what needs to be changed
2. The specific code modifications needed (as unified diff format if possible)
3. Any new methods or classes that need to be added
4. Any deprecated methods that need to be updated or removed

Format your response as a clear, actionable set of changes that can be applied to the codebase.'

This is a mock Claude server response. In a production setup, this would be replaced with an actual LLM inference.

## Note

This is an AI-generated update proposal. Please review carefully before merging.
