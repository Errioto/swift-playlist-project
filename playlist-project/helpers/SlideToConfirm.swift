//
//  SlideToConfirm.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 22/10/2025.
//
import SwiftUI

struct SlideToConfirm: View {

    var config: Config
    var onSwiped: () -> Void
    var isDisabled: Bool = false
    var resetTrigger: Bool = false

    // View Properties
    @State private var animateText: Bool = false
    @State private var offsetX: CGFloat = 0
    @State private var isCompleted: Bool = false

    var body: some View {
        GeometryReader { geometry in

            let size = geometry.size
            let knobSize = size.height
            let maxLimit = size.width - knobSize
            let progress: CGFloat =
                (maxLimit > 0) ? (isCompleted ? 1 : (offsetX / maxLimit)) : 0

            ZStack(alignment: .leading) {
                Capsule().fill(
                    .gray.opacity(0.25)
                        .shadow(.inner(color: .black.opacity(0.2), radius: 10))
                )

                // Capsule Tint
                let extraCapsuleWidth = (size.width - knobSize) * progress
                Capsule()
                    .fill(config.tint.gradient)
                    .frame(
                        width: knobSize + extraCapsuleWidth,
                        height: knobSize
                    )

                LeadingTextView(size, progress: progress)

                HStack(spacing: 0) {
                    KnobView(size, progress: progress, maxLimit: maxLimit)
                        .zIndex(1)
                    ShimmerTextView(size, progress: progress)
                }
            }

        }
        .frame(height: isCompleted ? 50 : config.height)
        .containerRelativeFrame(.horizontal) { value, _ in
            let ratio: CGFloat = isCompleted ? 0.5 : 0.8
            return value * ratio
        }
        .frame(maxWidth: 300)
        // disable interaction when swiped OR explicitly disabled
        .allowsHitTesting(!isCompleted && !isDisabled)
        .opacity(isDisabled ? 0.5 : 1.0)
        // Lifecycle control for the shimmer animation (single source of truth)
        .onChange(of: isDisabled) { _, newValue in
            if newValue {
                stopShimmer()
            } else {
                // only start if not completed already
                if !isCompleted { startShimmer() }
            }
        }
        .onChange(of: isCompleted) { _, newValue in
            if newValue {
                stopShimmer()
            } else {
                if !isDisabled { startShimmer() }
            }
        }
        .onAppear {
            // démarrer le shimmer seulement si activé et non complété
            if !isDisabled && !isCompleted {
                startShimmer()
            } else {
                animateText = false
            }
        }
        .onChange(of: resetTrigger) { _, newValue in
            if newValue {
                withAnimation(.smooth) {
                    isCompleted = false
                    offsetX = 0
                    animateText = false
                }
                // relance le shimmer si actif
                if !isDisabled {
                    startShimmer()
                }
            }
        }

    }

    // MARK: - Knob view
    func KnobView(_ size: CGSize, progress: CGFloat, maxLimit: CGFloat)
        -> some View
    {
        Circle()
            .fill(.background)
            .padding(6)
            .frame(width: size.height, height: size.height)
            .overlay {
                ZStack {
                    Image(systemName: "chevron.right")
                        .opacity(1 - progress)
                        .blur(radius: progress * 10)
                    Image(systemName: "checkmark")
                        .opacity(progress)
                        .blur(radius: (1 - progress) * 10)
                }.font(.title3.bold())
            }
            .contentShape(.circle)
            .scaleEffect(isCompleted ? 0.6 : 1, anchor: .center)
            .offset(x: isCompleted ? maxLimit : offsetX)
            .gesture(
                DragGesture()
                    .onChanged({ value in
                        guard !isDisabled && !isCompleted else { return }
                        offsetX = min(max(value.translation.width, 0), maxLimit)
                    }).onEnded({ _ in
                        guard !isDisabled && !isCompleted else { return }
                        if offsetX >= maxLimit {
                            // action complète
                            onSwiped()
                            stopShimmer()
                            withAnimation(.easeInOut) {
                                isCompleted = true
                            }
                        } else {
                            withAnimation(.easeInOut) {
                                offsetX = 0
                            }
                        }
                    })
            )
    }

    // MARK: - Shimmer Text View (ne contient plus de .task)
    func ShimmerTextView(_ size: CGSize, progress: CGFloat) -> some View {
        Text(isCompleted ? config.confirmationText : config.idlText)
            .foregroundStyle(.gray.opacity(0.6))
            .overlay {
                // Shimmer effect layer uses animateText boolean controlled par start/stop
                Rectangle()
                    .frame(height: 15)
                    .rotationEffect(.init(degrees: 90))
                    .visualEffect { [animateText] content, proxy in
                        content.offset(x: -proxy.size.width / 1.8).offset(
                            x: animateText ? proxy.size.width * 1.2 : 0
                        )
                    }
                    .mask(alignment: .leading) {
                        Text(config.idlText)
                    }
                    .blendMode(.softLight)
            }
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding(.trailing, size.height / 2)
            .mask {
                Rectangle()
                    .scale(x: 1 - progress, anchor: .trailing)
            }
            .frame(height: size.height)
    }

    // MARK: - start / stop shimmer centralisé
    private func startShimmer() {
        withAnimation(.linear(duration: 2.5).repeatForever(autoreverses: false))
        { animateText = true }
    }

    private func stopShimmer() {
        print("coucou1")
        animateText = false
    }

    // MARK: - Leading text
    func LeadingTextView(_ size: CGSize, progress: CGFloat) -> some View {
        ZStack {
            Text(config.onSwipeText)
                .opacity(isCompleted ? 0 : 1)
                .blur(radius: isCompleted ? 10 : 0)

            Text(config.confirmationText)
                .opacity(!isCompleted ? 0 : 1)
                .blur(radius: !isCompleted ? 10 : 0)
        }
        .fontWeight(.semibold)
        .foregroundStyle(config.foregroundColor)
        .frame(maxWidth: .infinity)
        .padding(.trailing, (size.height * (isCompleted ? 0.6 : 1)) / 2)
        .mask {
            Rectangle().scale(x: progress, anchor: .leading)
        }
    }

    struct Config {
        var idlText: String
        var onSwipeText: String
        var confirmationText: String
        var tint: Color
        var foregroundColor: Color
        var height: CGFloat = 70
    }
}

#Preview {
    SongListView()
}
