//
//  JobsDecodingTests.swift
//
//  Unit tests for jobs.json decoding.
//

import XCTest
@testable import Destini

final class JobsDecodingTests: XCTestCase {
    func testJobsJSONDecodesAndCountMatches() {
        do {
            // Prefer the test bundle, but JobLoader also falls back to repo path
            let bundle = Bundle(for: type(of: self))
            let jobs = try JobLoader.loadJobs(from: bundle)
            XCTAssertEqual(jobs.count, 30, "Expected 30 jobs in jobs.json")
        } catch {
            XCTFail("Decoding failed with error: \(error)")
        }
    }
}
