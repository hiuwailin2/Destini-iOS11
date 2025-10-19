//
//  DomainModels.swift
//  Destini
//
//  Created as part of domain modeling for mock data.
//

import Foundation

// Provide a local Identifiable protocol definition for Swift toolchains prior to 5.1.
#if swift(<5.1)
public protocol Identifiable {
    associatedtype ID: Hashable
    var id: ID { get }
}
#endif

public enum EmploymentType: String, Codable {
    case fullTime = "full_time"
    case partTime = "part_time"
    case contract = "contract"
    case temporary = "temporary"
    case internship = "internship"
    case freelance = "freelance"
}

public struct SalaryRange: Codable, Hashable {
    public let min: Double
    public let max: Double
    public let currency: String
    public let period: String

    public init(min: Double, max: Double, currency: String, period: String) {
        self.min = min
        self.max = max
        self.currency = currency
        self.period = period
    }

    // Swift 4.0 compatibility: provide explicit Hashable/Equatable
    public static func == (lhs: SalaryRange, rhs: SalaryRange) -> Bool {
        return lhs.min == rhs.min && lhs.max == rhs.max && lhs.currency == rhs.currency && lhs.period == rhs.period
    }

    public var hashValue: Int { // deprecated in modern Swift but valid for Swift 4
        return min.hashValue ^ max.hashValue ^ currency.hashValue ^ period.hashValue
    }
}

public struct Location: Codable, Hashable {
    public let city: String
    public let region: String?
    public let country: String
    public let isRemote: Bool

    public init(city: String, region: String?, country: String, isRemote: Bool) {
        self.city = city
        self.region = region
        self.country = country
        self.isRemote = isRemote
    }

    private enum CodingKeys: String, CodingKey {
        case city
        case region
        case country
        case isRemote = "remote"
    }

    public static func == (lhs: Location, rhs: Location) -> Bool {
        return lhs.city == rhs.city && lhs.region == rhs.region && lhs.country == rhs.country && lhs.isRemote == rhs.isRemote
    }

    public var hashValue: Int {
        return city.hashValue ^ (region?.hashValue ?? 0) ^ country.hashValue ^ (isRemote ? 1 : 0)
    }
}

public struct Company: Codable, Hashable, Identifiable {
    public typealias ID = String

    public let id: ID
    public let name: String
    public let website: String?
    public let industry: String?

    public init(id: ID, name: String, website: String?, industry: String?) {
        self.id = id
        self.name = name
        self.website = website
        self.industry = industry
    }

    public static func == (lhs: Company, rhs: Company) -> Bool {
        return lhs.id == rhs.id && lhs.name == rhs.name && lhs.website == rhs.website && lhs.industry == rhs.industry
    }

    public var hashValue: Int { return id.hashValue ^ name.hashValue ^ (website?.hashValue ?? 0) ^ (industry?.hashValue ?? 0) }
}

public struct Job: Codable, Hashable, Identifiable {
    public typealias ID = String

    public let id: ID
    public let title: String
    public let description: String
    public let company: Company
    public let location: Location
    public let employmentType: EmploymentType
    public let salaryRange: SalaryRange

    public init(id: ID,
                title: String,
                description: String,
                company: Company,
                location: Location,
                employmentType: EmploymentType,
                salaryRange: SalaryRange) {
        self.id = id
        self.title = title
        self.description = description
        self.company = company
        self.location = location
        self.employmentType = employmentType
        self.salaryRange = salaryRange
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case company
        case location
        case employmentType
        case salaryRange
    }

    public static func == (lhs: Job, rhs: Job) -> Bool {
        return lhs.id == rhs.id
            && lhs.title == rhs.title
            && lhs.description == rhs.description
            && lhs.company == rhs.company
            && lhs.location == rhs.location
            && lhs.employmentType == rhs.employmentType
            && lhs.salaryRange == rhs.salaryRange
    }

    public var hashValue: Int {
        return id.hashValue ^ title.hashValue ^ description.hashValue ^ company.hashValue ^ location.hashValue ^ employmentType.rawValue.hashValue ^ salaryRange.hashValue
    }
}
