import Foundation


enum MusicPlayerStatus {
    case playing
    case paused
    case stopped

    var currentStatus: String {
        switch self {
        case .playing:
            return "playing"
        case .paused:
            return "paused"
        case .stopped:
            return "stopped"
        }
    }
}

var myMusic = MusicPlayerStatus.playing
myMusic = .paused

print(myMusic.currentStatus)