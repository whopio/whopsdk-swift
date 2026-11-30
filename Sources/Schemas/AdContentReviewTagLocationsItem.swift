import Foundation

/// Where on the ad the review found this. `creative` is the image or video, and `audio` is what is said or heard in it. `copy` is the ad's text, and `destination` is the landing page. Empty on reviews saved before findings recorded where they were found.
public enum AdContentReviewTagLocationsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case creative
    case audio
    case copy
    case destination
}