import AVFoundation
import Foundation

class AudioPlayerManager: ObservableObject {
    @Published var isPlaying = false
    @Published var isLoading = false
    @Published var currentVerseKey: String?

    private var player: AVPlayer?
    private var statusObservation: NSKeyValueObservation?
    private var endObserver: Any?

    init() {
        // Allow audio playback even in silent mode
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    func togglePlayback(for quote: Quote) {
        let verseKey = "\(quote.chapterNumber):\(quote.verseNumber)"

        if currentVerseKey == verseKey && isPlaying {
            pause()
            return
        }

        if currentVerseKey == verseKey && !isPlaying {
            player?.play()
            isPlaying = true
            return
        }

        // New verse — fetch audio
        stop()
        currentVerseKey = verseKey
        isLoading = true

        fetchAudioURL(chapter: quote.chapterNumber, verse: quote.verseNumber) { [weak self] audioURL in
            guard let self, let audioURL else {
                DispatchQueue.main.async {
                    self?.isLoading = false
                }
                return
            }
            DispatchQueue.main.async {
                self.playAudio(from: audioURL)
            }
        }
    }

    func stop() {
        player?.pause()
        player = nil
        statusObservation = nil
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
        }
        endObserver = nil
        isPlaying = false
        isLoading = false
        currentVerseKey = nil
    }

    private func pause() {
        player?.pause()
        isPlaying = false
    }

    private func fetchAudioURL(chapter: Int, verse: Int, completion: @escaping (URL?) -> Void) {
        let urlString = "https://api.alquran.cloud/v1/ayah/\(chapter):\(verse)/ar.alafasy"
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let dataObj = json["data"] as? [String: Any],
                  let audioString = dataObj["audio"] as? String,
                  let audioURL = URL(string: audioString) else {
                completion(nil)
                return
            }
            completion(audioURL)
        }.resume()
    }

    private func playAudio(from url: URL) {
        let item = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: item)

        statusObservation = item.observe(\.status) { [weak self] item, _ in
            DispatchQueue.main.async {
                switch item.status {
                case .readyToPlay:
                    self?.isLoading = false
                    self?.isPlaying = true
                    self?.player?.play()
                case .failed:
                    self?.isLoading = false
                default:
                    break
                }
            }
        }

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: item,
            queue: .main
        ) { [weak self] _ in
            self?.isPlaying = false
        }
    }
}
