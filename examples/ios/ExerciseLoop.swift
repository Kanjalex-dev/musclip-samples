import AVFoundation
import SwiftUI
import UIKit

/// Plays an exercise animation in a loop, with no controls and no sound.
///
///     ExerciseLoop(url: Bundle.main.url(forResource: "barbell-squat-male-480", withExtension: "mp4")!)
///         .aspectRatio(1, contentMode: .fit)
struct ExerciseLoop: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> LoopView { LoopView() }

    func updateUIView(_ view: LoopView, context: Context) { view.show(url) }

    static func dismantleUIView(_ view: LoopView, coordinator: ()) { view.stop() }
}

final class LoopView: UIView {
    private let player = AVQueuePlayer()
    private var looper: AVPlayerLooper?
    private var url: URL?

    override class var layerClass: AnyClass { AVPlayerLayer.self }

    override init(frame: CGRect) {
        super.init(frame: frame)
        player.isMuted = true
        player.preventsDisplaySleepDuringVideoPlayback = false
        (layer as? AVPlayerLayer)?.player = player
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    func show(_ newURL: URL) {
        guard newURL != url else { return }
        url = newURL
        looper?.disableLooping()
        player.removeAllItems()
        looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: newURL))
        player.play()
    }

    func stop() {
        looper?.disableLooping()
        player.pause()
    }
}
