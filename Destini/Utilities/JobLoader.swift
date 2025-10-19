//
//  JobLoader.swift
//  Destini
//
//  Utilities to decode bundled mock jobs JSON.
//

import Foundation

public enum JobLoaderError: Error {
    case resourceNotFound
}

public final class JobLoader {
    public static func loadJobs(from bundle: Bundle = .main) throws -> [Job] {
        if let url = bundle.url(forResource: "jobs", withExtension: "json") {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            return try decoder.decode([Job].self, from: data)
        }
        // Fallback: attempt to locate the JSON in the repository relative to this source file
        let thisFile = URL(fileURLWithPath: #file)
        // .../Destini/Utilities/JobLoader.swift -> navigate up to project root and into Resources/jobs.json
        let projectRoot = thisFile.deletingLastPathComponent() // Utilities
            .deletingLastPathComponent() // Destini
        let possiblePaths = [
            projectRoot.appendingPathComponent("Resources/jobs.json"),
            projectRoot.appendingPathComponent("Destini/Resources/jobs.json"),
            projectRoot.appendingPathComponent("../Resources/jobs.json")
        ]
        for path in possiblePaths {
            if FileManager.default.fileExists(atPath: path.path) {
                let data = try Data(contentsOf: path)
                let decoder = JSONDecoder()
                return try decoder.decode([Job].self, from: data)
            }
        }
        throw JobLoaderError.resourceNotFound
    }
}
