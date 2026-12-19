import Foundation

/// The region `percentage` and `fixed` describe: where a payment is processed, or where a payout is sent. `null` when they apply in every region.
public enum AccountFeeRegion: String, Codable, Hashable, CaseIterable, Sendable {
    case usa
    case eu
    case ca
    case uk
    case au
    case co
    case mx
    case ke
    case cl
    case pe
    case ar
    case cr
    case gt
    case uy
    case br
    case ph
    case ng
    case my
    case `do`
    case sv
    case hn
    case ec
    case py
    case bo
    case za
    case `in`
    case id
    case pk
    case ae
    case hk
    case np
    case tr
    case bd
    case vn
    case gh
    case ug
    case rw
    case th
    case jp
    case sg
    case il
    case lk
}