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

            // Sleep blue wash, top right
            RadialGradient(
                colors: [Theme.Palette.sleep.opacity(0.12), Theme.Palette.sleep.opacity(0.04), .clear],
                center: UnitPoint(x: 0.75, y: 0.05),
                startRadius: 0,
                endRadius: 500
            )

            // Recovery green wash, top left
            RadialGradient(
                colors: [Theme.Palette.recovery.opacity(0.08), Theme.Palette.recovery.opacity(0.03), .clear],
                center: UnitPoint(x: 0.2, y: 0.0),
                startRadius: 0,
                endRadius: 400
            )

            if warm {
                // Stress glow at the top for Today's "something's off"
                RadialGradient(
                    colors: [Theme.Palette.stress.opacity(0.15), Theme.Palette.stress.opacity(0.05), .clear],
                    center: UnitPoint(x: 0.5, y: 0.0),
                    startRadius: 0,
                    endRadius: 600
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// The home-screen widgets' background: the wash, with a surface-coloured layer over them so labels and values keep their contrast.
struct WidgetBackground: View {
    var body: some View {
        BlobBackground()
            .overlay(Theme.Palette.surface.opacity(0.78).ignoresSafeArea())
    }
}
