import Foundation
@testable import GlassEQAudio
import Testing

@Suite
struct CaptureSampleRateTests {
    @Test
    func outputSupportingTapRateUsesTapRate() {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 48_000,
            outputNominalSampleRate: 44_100,
            outputAvailableSampleRates: [44_100...44_100, 48_000...48_000]
        )
        #expect(rate == 48_000)
    }

    @Test
    func outputWithoutTapRateUsesOutputRate() {
        // Bluetooth A2DP device fixed at 44.1 kHz (plus a 16 kHz telephony format).
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 48_000,
            outputNominalSampleRate: 44_100,
            outputAvailableSampleRates: [16_000...16_000, 44_100...44_100]
        )
        #expect(rate == 44_100)
    }

    @Test
    func continuousRangeContainingTapRateUsesTapRate() {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 48_000,
            outputNominalSampleRate: 96_000,
            outputAvailableSampleRates: [8_000...192_000]
        )
        #expect(rate == 48_000)
    }

    @Test
    func unknownAvailableRatesPreserveTapRate() {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 48_000,
            outputNominalSampleRate: 44_100,
            outputAvailableSampleRates: []
        )
        #expect(rate == 48_000)
    }

    @Test
    func invalidTapRateFallsBackToOutputRate() {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 0,
            outputNominalSampleRate: 44_100,
            outputAvailableSampleRates: [44_100...44_100]
        )
        #expect(rate == 44_100)
    }

    @Test
    func invalidRatesFallBackToDefault()  {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 0,
            outputNominalSampleRate: 0,
            outputAvailableSampleRates: []
        )
        #expect(rate == 48_000)
    }

    @Test
    func nearMatchWithinOneHertzCountsAsSupported() {
        let rate = SystemTapAudioEngine.captureSampleRate(
            tapRate: 48_000.5,
            outputNominalSampleRate: 44_100,
            outputAvailableSampleRates: [48_000...48_000]
        )
        #expect(rate == 48_000.5)
    }
}
