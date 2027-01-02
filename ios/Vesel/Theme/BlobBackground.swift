import SwiftUI

/// One faint wash of the data colours at the top right behind the glass: mostly sleep blue, a fainter touch of recovery green over it.
/// `warm` adds a quiet stress-coloured glow at the top for Today's "something's off".
///
/// Uses radial gradients rather than blurred circles: a large `.blur(radius:)` forces an offscreen
/// render pass that breaks the native NavigationStack push/pop transition. Gradients give the same
/// soft wash with no offscreen rendering, so pages animate like a native app.
struct BlobBackground: View {
    var warm = false

    var body: some View {
        ZStack {
            Theme.Palette.background
            radial(Theme.Palette.sleep, opacity: 0.10, radius: 400)
                .offset(x: 80, y: -300)
            radial(Theme.Palette.recovery, opacity: 0.07, radius: 280)
                .offset(x: -100, y: -250)
            if warm {
                radial(Theme.Palette.stress, opacity: 0.18, radius: 440)
                    .offset(x: 80, y: -220)
            }
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }

    private func radial(_ color: Color, opacity: Double, radius: CGFloat) -> some View {
        RadialGradient(
            colors: [color.opacity(opacity), color.opacity(opacity * 0.4), .clear],
            center: .center,
            startRadius: 0,
            endRadius: radius
        )
        .frame(width: radius * 2, height: radius * 2)
    }
}

/// The home-screen widgets' background: the wash, with a surface-coloured layer over them so labels and values keep their contrast.
struct WidgetBackground: View {
    var body: some View {
        BlobBackground()
            .overlay(Theme.Palette.surface.opacity(0.78).ignoresSafeArea())
    }
}
