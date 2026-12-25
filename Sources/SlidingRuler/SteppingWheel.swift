//
//  SteppingWheel.swift
//
//  SlidingRuler
//
//  MIT License
//
//  Copyright (c) 2020 Pierre Tacchi
//

import SwiftUI
import UIKit

// MARK: - State

enum SteppingWheelState {
    case idle
    case dragging
    case decelerating
}

// MARK: - Style Configuration

/// Complete visual style for SteppingWheel
public struct SteppingWheelStyle {

    // MARK: - Tick Appearance

    public var tickColor: Color
    public var minorTickWidth: CGFloat
    public var majorTickWidth: CGFloat
    public var minorTickHeight: CGFloat
    public var majorTickHeight: CGFloat
    public var majorTickInterval: Int
    public var tickFadeEnabled: Bool
    public var tickCenterOpacity: CGFloat
    public var tickEdgeOpacity: CGFloat

    // MARK: - Center Indicator

    public var showCenterIndicator: Bool
    public var centerIndicatorStyle: CenterIndicatorStyle
    public var accentColor: Color
    public var centerIndicatorWidth: CGFloat
    public var centerIndicatorHeight: CGFloat

    // MARK: - Background

    public var backgroundColor: Color?
    public var showEdgeFade: Bool
    public var edgeFadeColor: Color
    public var edgeFadeWidth: CGFloat

    // MARK: - Layout

    public var tickSpacing: CGFloat
    public var height: CGFloat

    public enum CenterIndicatorStyle {
        case line
        case lineWithGlow
        case box
        case triangle
        case none
    }

    public init(
        tickColor: Color = .white,
        minorTickWidth: CGFloat = 1.5,
        majorTickWidth: CGFloat = 2,
        minorTickHeight: CGFloat = 12,
        majorTickHeight: CGFloat = 20,
        majorTickInterval: Int = 5,
        tickFadeEnabled: Bool = true,
        tickCenterOpacity: CGFloat = 0.6,
        tickEdgeOpacity: CGFloat = 0.15,
        showCenterIndicator: Bool = true,
        centerIndicatorStyle: CenterIndicatorStyle = .line,
        accentColor: Color = .white,
        centerIndicatorWidth: CGFloat = 2,
        centerIndicatorHeight: CGFloat = 28,
        backgroundColor: Color? = nil,
        showEdgeFade: Bool = true,
        edgeFadeColor: Color = .black,
        edgeFadeWidth: CGFloat = 50,
        tickSpacing: CGFloat = 12,
        height: CGFloat = 48
    ) {
        self.tickColor = tickColor
        self.minorTickWidth = minorTickWidth
        self.majorTickWidth = majorTickWidth
        self.minorTickHeight = minorTickHeight
        self.majorTickHeight = majorTickHeight
        self.majorTickInterval = majorTickInterval
        self.tickFadeEnabled = tickFadeEnabled
        self.tickCenterOpacity = tickCenterOpacity
        self.tickEdgeOpacity = tickEdgeOpacity
        self.showCenterIndicator = showCenterIndicator
        self.centerIndicatorStyle = centerIndicatorStyle
        self.accentColor = accentColor
        self.centerIndicatorWidth = centerIndicatorWidth
        self.centerIndicatorHeight = centerIndicatorHeight
        self.backgroundColor = backgroundColor
        self.showEdgeFade = showEdgeFade
        self.edgeFadeColor = edgeFadeColor
        self.edgeFadeWidth = edgeFadeWidth
        self.tickSpacing = tickSpacing
        self.height = height
    }

    // MARK: - Presets

    public static let minimal = SteppingWheelStyle(
        tickColor: .white,
        minorTickWidth: 1,
        majorTickWidth: 1.5,
        minorTickHeight: 10,
        majorTickHeight: 16,
        majorTickInterval: 5,
        tickFadeEnabled: true,
        tickCenterOpacity: 0.5,
        tickEdgeOpacity: 0.1,
        showCenterIndicator: true,
        centerIndicatorStyle: .line,
        accentColor: .white,
        centerIndicatorWidth: 2,
        centerIndicatorHeight: 24,
        backgroundColor: nil,
        showEdgeFade: false,
        edgeFadeColor: .black,
        edgeFadeWidth: 0,
        tickSpacing: 10,
        height: 40
    )

    public static let `default` = SteppingWheelStyle()

    public static func pro(accent: Color) -> SteppingWheelStyle {
        SteppingWheelStyle(
            tickColor: .white,
            minorTickWidth: 1.5,
            majorTickWidth: 2.5,
            minorTickHeight: 12,
            majorTickHeight: 22,
            majorTickInterval: 5,
            tickFadeEnabled: true,
            tickCenterOpacity: 0.7,
            tickEdgeOpacity: 0.1,
            showCenterIndicator: true,
            centerIndicatorStyle: .lineWithGlow,
            accentColor: accent,
            centerIndicatorWidth: 2.5,
            centerIndicatorHeight: 30,
            backgroundColor: Color(white: 0.06),
            showEdgeFade: true,
            edgeFadeColor: .black,
            edgeFadeWidth: 60,
            tickSpacing: 14,
            height: 52
        )
    }

    public static let compact = SteppingWheelStyle(
        tickColor: .white,
        minorTickWidth: 1,
        majorTickWidth: 1.5,
        minorTickHeight: 8,
        majorTickHeight: 12,
        majorTickInterval: 5,
        tickFadeEnabled: true,
        tickCenterOpacity: 0.5,
        tickEdgeOpacity: 0.15,
        showCenterIndicator: true,
        centerIndicatorStyle: .line,
        accentColor: .white,
        centerIndicatorWidth: 1.5,
        centerIndicatorHeight: 16,
        backgroundColor: nil,
        showEdgeFade: false,
        edgeFadeColor: .black,
        edgeFadeWidth: 0,
        tickSpacing: 8,
        height: 32
    )
}

// MARK: - Legacy Config (backward compatibility)

public struct SteppingWheelConfig {
    public var tickSpacing: CGFloat
    public var showLabels: Bool
    public var labelInterval: Int
    public var accentColor: Color
    public var height: CGFloat
    public var minorTickHeight: CGFloat
    public var majorTickHeight: CGFloat
    public var majorTickInterval: Int

    public init(
        tickSpacing: CGFloat = 12,
        showLabels: Bool = false,
        labelInterval: Int = 10,
        accentColor: Color = .white,
        height: CGFloat = 48,
        minorTickHeight: CGFloat = 12,
        majorTickHeight: CGFloat = 20,
        majorTickInterval: Int = 5
    ) {
        self.tickSpacing = tickSpacing
        self.showLabels = showLabels
        self.labelInterval = labelInterval
        self.accentColor = accentColor
        self.height = height
        self.minorTickHeight = minorTickHeight
        self.majorTickHeight = majorTickHeight
        self.majorTickInterval = majorTickInterval
    }

    public static let `default` = SteppingWheelConfig()

    func toStyle() -> SteppingWheelStyle {
        SteppingWheelStyle(
            tickColor: .white,
            minorTickHeight: minorTickHeight,
            majorTickHeight: majorTickHeight,
            majorTickInterval: majorTickInterval,
            accentColor: accentColor,
            showEdgeFade: false,
            tickSpacing: tickSpacing,
            height: height
        )
    }
}

// MARK: - SteppingWheel View (Canvas-based for performance)

@available(iOS 15.0, *)
public struct SteppingWheel<V>: View where V: BinaryFloatingPoint, V.Stride: BinaryFloatingPoint {

    @Binding private var value: V
    private let bounds: ClosedRange<V>
    private let step: V.Stride
    private let onStep: ((V) -> Void)?
    private let onEditingChanged: ((Bool) -> Void)?
    private let style: SteppingWheelStyle

    /// Optional callback to get dynamic bounds during drag.
    /// When provided, the wheel enforces these bounds instead of the static `bounds`.
    /// Use this for sync mode where valid range can change based on video positions.
    private let dynamicBounds: (() -> ClosedRange<V>)?

    /// Optional callback to get the current actual position synchronously.
    /// This is called at the START of a drag to get the true position before capturing dragStartValue.
    /// Use this when the value binding might be stale (e.g., after video playback where wheel doesn't roll).
    private let getCurrentPosition: (() -> V)?

    /// Changing this value immediately cancels the current drag or inertia.
    /// Clients use it to hand control to another timeline input, such as a
    /// slider, without allowing both controls to keep changing the value.
    private let cancellationToken: Int

    @State private var state: SteppingWheelState = .idle
    @State private var dragStartValue: V = 0
    @State private var dragOffset: CGFloat = 0
    @State private var previousStepIndex: Int = 0
    @State private var animationTimer: VSynchedTimer?
    @State private var velocity: CGFloat = 0
    @State private var isEditingSessionActive = false
    @State private var haptics = WheelHaptics()

    // MARK: - Computed

    /// Active bounds - uses dynamic bounds if provided, otherwise static bounds
    private var activeBounds: ClosedRange<V> {
        dynamicBounds?() ?? bounds
    }

    /// Step count based on active bounds
    private var activeStepCount: Int {
        Int((activeBounds.upperBound - activeBounds.lowerBound) / V(step)) + 1
    }

    private var currentStepIndex: Int {
        Int(((value - activeBounds.lowerBound) / V(step)).rounded())
    }

    private var stepCount: Int {
        Int((bounds.upperBound - bounds.lowerBound) / V(step)) + 1
    }

    private var snappedValue: V {
        let currentBounds = activeBounds
        let stepIndex = ((value - currentBounds.lowerBound) / V(step)).rounded()
        let snapped = currentBounds.lowerBound + V(stepIndex) * V(step)
        return min(max(snapped, currentBounds.lowerBound), currentBounds.upperBound)
    }

    private var renderOffset: CGFloat {
        let currentBounds = activeBounds
        let stepIndex = (value - currentBounds.lowerBound) / V(step)
        return -CGFloat(stepIndex) * style.tickSpacing
    }

    // MARK: - Init

    public init(
        value: Binding<V>,
        in bounds: ClosedRange<V>,
        step: V.Stride = 1,
        style: SteppingWheelStyle = .default,
        dynamicBounds: (() -> ClosedRange<V>)? = nil,
        getCurrentPosition: (() -> V)? = nil,
        cancellationToken: Int = 0,
        onStep: ((V) -> Void)? = nil,
        onEditingChanged: ((Bool) -> Void)? = nil
    ) {
        self._value = value
        self.bounds = bounds
        self.step = step
        self.style = style
        self.dynamicBounds = dynamicBounds
        self.getCurrentPosition = getCurrentPosition
        self.cancellationToken = cancellationToken
        self.onStep = onStep
        self.onEditingChanged = onEditingChanged
    }

    public init(
        value: Binding<V>,
        in bounds: ClosedRange<V>,
        step: V.Stride = 1,
        config: SteppingWheelConfig,
        dynamicBounds: (() -> ClosedRange<V>)? = nil,
        getCurrentPosition: (() -> V)? = nil,
        cancellationToken: Int = 0,
        onStep: ((V) -> Void)? = nil,
        onEditingChanged: ((Bool) -> Void)? = nil
    ) {
        self._value = value
        self.bounds = bounds
        self.step = step
        self.style = config.toStyle()
        self.dynamicBounds = dynamicBounds
        self.getCurrentPosition = getCurrentPosition
        self.cancellationToken = cancellationToken
        self.onStep = onStep
        self.onEditingChanged = onEditingChanged
    }

    // MARK: - Body

    public var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Background
                if let bgColor = style.backgroundColor {
                    bgColor
                }

                // Canvas-based ticks (high performance)
                ticksCanvas(size: geometry.size)

                // Edge fades
                if style.showEdgeFade {
                    edgeFadeOverlay
                }

                // Center indicator (overlay, not in canvas for flexibility)
                if style.showCenterIndicator {
                    centerIndicator
                }
            }
            .clipped()
        }
        .frame(height: style.height)
        .contentShape(Rectangle())
        .onHorizontalDragGesture(
            initialTouch: handleTouchBegan,
            prematureEnd: handleTouchEnded,
            perform: handleDrag
        )
        .onChange(of: cancellationToken) { _ in
            cancelInteraction(shouldSnap: false)
        }
        .onDisappear {
            cancelInteraction(shouldSnap: false)
        }
    }

    // MARK: - Canvas Rendering (Performance Optimized)

    private func ticksCanvas(size: CGSize) -> some View {
        Canvas { context, canvasSize in
            let centerX = canvasSize.width / 2
            let centerY = canvasSize.height / 2

            // 🎯 Use ACTIVE bounds for consistent rendering
            let currentBounds = activeBounds
            let currentStepCount = activeStepCount

            // Calculate current offset
            var offset: CGFloat
            switch state {
            case .idle:
                offset = renderOffset
            case .dragging, .decelerating:
                // 🎯 FIX: Clamp dragStartValue to bounds before calculating offset
                // This prevents rendering artifacts when dragStartValue is out of bounds
                let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, dragStartValue))
                let stepIndex = (clampedDragStart - currentBounds.lowerBound) / V(step)
                let baseOffset = -CGFloat(stepIndex) * style.tickSpacing
                offset = baseOffset + dragOffset
            }

            // 🎯 FIX: Clamp offset to valid rendering range
            // The offset should never show ticks beyond the valid bounds
            // Max left offset = 0 (first tick at center), Max right offset = -(stepCount-1)*spacing
            let maxLeftOffset = CGFloat(currentStepCount) * style.tickSpacing  // Some extra margin
            let maxRightOffset = -CGFloat(currentStepCount) * style.tickSpacing
            offset = max(maxRightOffset, min(maxLeftOffset, offset))

            // Calculate visible tick range (only draw what's on screen)
            let ticksOnScreen = Int(canvasSize.width / style.tickSpacing) + 4
            let centerTickIndex = Int(-offset / style.tickSpacing)
            let startTick = max(0, centerTickIndex - ticksOnScreen / 2)
            let endTick = min(currentStepCount - 1, centerTickIndex + ticksOnScreen / 2)

            // 🎯 FIX: Guard against invalid range (startTick > endTick)
            // This can happen when offset is way out of bounds
            guard startTick <= endTick, currentStepCount > 0 else { return }

            // Draw only visible ticks
            for i in startTick...endTick {
                let tickX = centerX + offset + CGFloat(i) * style.tickSpacing

                // Skip if off-screen
                guard tickX > -style.tickSpacing && tickX < canvasSize.width + style.tickSpacing else {
                    continue
                }

                let isMajor = i % style.majorTickInterval == 0
                let tickWidth = isMajor ? style.majorTickWidth : style.minorTickWidth
                let tickHeight = isMajor ? style.majorTickHeight : style.minorTickHeight

                // Calculate opacity based on distance from center
                let distanceFromCenter = abs(tickX - centerX) / (canvasSize.width / 2)
                let opacity: CGFloat
                if style.tickFadeEnabled {
                    let range = style.tickCenterOpacity - style.tickEdgeOpacity
                    opacity = style.tickCenterOpacity - (min(distanceFromCenter, 1.0) * range)
                } else {
                    opacity = style.tickCenterOpacity
                }

                // Draw tick
                let tickRect = CGRect(
                    x: tickX - tickWidth / 2,
                    y: centerY - tickHeight / 2,
                    width: tickWidth,
                    height: tickHeight
                )

                let tickPath = Path(roundedRect: tickRect, cornerRadius: tickWidth / 2)
                context.fill(tickPath, with: .color(style.tickColor.opacity(opacity)))
            }
        }
    }

    // MARK: - Edge Fade Overlay

    private var edgeFadeOverlay: some View {
        HStack {
            LinearGradient(
                colors: [style.edgeFadeColor, style.edgeFadeColor.opacity(0)],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: style.edgeFadeWidth)

            Spacer()

            LinearGradient(
                colors: [style.edgeFadeColor.opacity(0), style.edgeFadeColor],
                startPoint: .leading,
                endPoint: .trailing
            )
            .frame(width: style.edgeFadeWidth)
        }
    }

    // MARK: - Center Indicator

    @ViewBuilder
    private var centerIndicator: some View {
        switch style.centerIndicatorStyle {
        case .line:
            RoundedRectangle(cornerRadius: style.centerIndicatorWidth / 2)
                .fill(style.accentColor)
                .frame(width: style.centerIndicatorWidth, height: style.centerIndicatorHeight)

        case .lineWithGlow:
            ZStack {
                RoundedRectangle(cornerRadius: style.centerIndicatorWidth / 2)
                    .fill(style.accentColor)
                    .frame(width: style.centerIndicatorWidth + 4, height: style.centerIndicatorHeight + 4)
                    .blur(radius: 6)
                    .opacity(0.5)

                RoundedRectangle(cornerRadius: style.centerIndicatorWidth / 2)
                    .fill(style.accentColor)
                    .frame(width: style.centerIndicatorWidth, height: style.centerIndicatorHeight)
            }

        case .box:
            RoundedRectangle(cornerRadius: 4)
                .stroke(style.accentColor, lineWidth: 1.5)
                .frame(width: style.centerIndicatorWidth * 10, height: style.centerIndicatorHeight)

        case .triangle:
            VStack(spacing: 0) {
                Triangle()
                    .fill(style.accentColor)
                    .frame(width: 8, height: 6)
                Spacer()
                Triangle()
                    .fill(style.accentColor)
                    .frame(width: 8, height: 6)
                    .rotationEffect(.degrees(180))
            }
            .frame(height: style.centerIndicatorHeight)

        case .none:
            EmptyView()
        }
    }

    // MARK: - Gesture Handling

    private func handleTouchBegan() {
        cancelAnimation()
        state = .idle
        dragOffset = 0
        velocity = 0
        haptics.prepare()
    }

    private func handleTouchEnded() {
        if state == .dragging {
            var transaction = Transaction()
            transaction.disablesAnimations = true
            withTransaction(transaction) {
                state = .idle
                dragOffset = 0
            }
            snapToNearestStep()
        }
        endEditingSessionIfNeeded()
    }

    private func handleDrag(_ gesture: HorizontalDragGestureValue) {
        switch gesture.state {
        case .began:
            dragBegan(gesture)
        case .changed:
            dragChanged(gesture)
        case .ended:
            dragEnded(gesture)
        case .cancelled, .failed:
            dragCancelled()
        default:
            break
        }
    }

    private func dragBegan(_ gesture: HorizontalDragGestureValue) {
        cancelAnimation()

        // 🎯 FIX: Get the ACTUAL current position SYNCHRONOUSLY before anything else
        // This fixes the race condition where:
        // 1. Videos play to the end (wheel value doesn't update during playback)
        // 2. User starts dragging
        // 3. onEditingChanged tries to update binding but it's async
        // 4. We read stale value and capture wrong dragStartValue
        //
        // By calling getCurrentPosition() FIRST, we get the actual video position
        // synchronously, bypassing the async binding update issue.
        let actualPosition: V
        if let getPosition = getCurrentPosition {
            actualPosition = getPosition()
        } else {
            actualPosition = value
        }

        // 🎯 CRITICAL: Call onEditingChanged to notify client that editing started
        beginEditingSessionIfNeeded()

        // 🎯 BIDIRECTIONAL: Clamp the ACTUAL position to current bounds before capturing
        let currentBounds = activeBounds
        let clampedValue = max(currentBounds.lowerBound, min(currentBounds.upperBound, actualPosition))

        // Capture the correctly positioned value as our drag start
        dragStartValue = clampedValue

        // Also update the binding to match the actual position
        if value != clampedValue {
            value = clampedValue
        }

        dragOffset = 0
        previousStepIndex = currentStepIndex
        velocity = 0
        state = .dragging
    }

    private func dragChanged(_ gesture: HorizontalDragGestureValue) {
        let rawOffset = gesture.translation.width
        velocity = gesture.velocity

        // 🎯 Use ACTIVE bounds (dynamic if provided, otherwise static)
        let currentBounds = activeBounds
        let currentStepCount = activeStepCount

        // 🎯 CRITICAL FIX: If dragStartValue is out of bounds, reset it to the nearest boundary
        // This can happen when bounds change (e.g., sync mode activated while at a position)
        let wasDragStartOutOfBounds = dragStartValue < currentBounds.lowerBound || dragStartValue > currentBounds.upperBound
        let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, dragStartValue))

        // If we had to clamp dragStartValue, update it to prevent further drift
        if wasDragStartOutOfBounds {
            dragStartValue = clampedDragStart
        }

        let startStepIndex = Int((clampedDragStart - currentBounds.lowerBound) / V(step))

        // Offset limits: how far can we drag in each direction
        // Drag LEFT (negative offset) = toward higher values (forward)
        // Drag RIGHT (positive offset) = toward lower values (backward)
        let maxOffsetLeft = -CGFloat(max(0, currentStepCount - 1 - startStepIndex)) * style.tickSpacing
        let maxOffsetRight = CGFloat(startStepIndex) * style.tickSpacing

        // Rubber band at edges (with dynamic bounds enforcement)
        var clampedOffset: CGFloat
        if rawOffset < maxOffsetLeft {
            let overflow = rawOffset - maxOffsetLeft
            clampedOffset = maxOffsetLeft + overflow * 0.2
        } else if rawOffset > maxOffsetRight {
            let overflow = rawOffset - maxOffsetRight
            clampedOffset = maxOffsetRight + overflow * 0.2
        } else {
            clampedOffset = rawOffset
        }

        // 🎯 HARD CLAMP: Limit rubber-band stretch to prevent extreme offsets
        let maxRubberBand = CGFloat(currentStepCount) * style.tickSpacing * 0.5
        let hardMaxLeft = maxOffsetLeft - maxRubberBand
        let hardMaxRight = maxOffsetRight + maxRubberBand
        clampedOffset = max(hardMaxLeft, min(hardMaxRight, clampedOffset))

        dragOffset = clampedOffset

        // Original direction: drag LEFT (negative) = forward, drag RIGHT (positive) = backward
        let stepsDelta = Int((-rawOffset / style.tickSpacing).rounded())
        let newStepIndex = startStepIndex + stepsDelta
        let clampedIndex = max(0, min(currentStepCount - 1, newStepIndex))

        if clampedIndex != previousStepIndex {
            haptics.step(velocity: gesture.velocity, spacing: style.tickSpacing)
            previousStepIndex = clampedIndex
        }

        // 🎯 Calculate and clamp value to bounds (bidirectional)
        let newValue = currentBounds.lowerBound + V(clampedIndex) * V(step)
        let clampedValue = max(currentBounds.lowerBound, min(currentBounds.upperBound, newValue))
        if value != clampedValue {
            value = clampedValue
            onStep?(clampedValue)
        }
    }

    private func dragEnded(_ gesture: HorizontalDragGestureValue) {
        let endVelocity = gesture.velocity

        // 🎯 Use ACTIVE bounds (dynamic if provided, otherwise static)
        let currentBounds = activeBounds
        let currentStepCount = activeStepCount

        // 🎯 BIDIRECTIONAL: Check boundaries using clamped values
        let isAtStartBoundary = value <= currentBounds.lowerBound
        let isAtEndBoundary = value >= currentBounds.upperBound

        // Check if we're in rubber-band state (dragged past boundary)
        // Original direction: drag LEFT (negative) = forward, drag RIGHT (positive) = backward
        let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, dragStartValue))
        let startStepIndex = Int((clampedDragStart - currentBounds.lowerBound) / V(step))
        let maxOffsetLeft = -CGFloat(max(0, currentStepCount - 1 - startStepIndex)) * style.tickSpacing
        let maxOffsetRight = CGFloat(startStepIndex) * style.tickSpacing

        // Velocity direction (original convention):
        // - Negative velocity → moving left → toward higher values (forward)
        // - Positive velocity → moving right → toward lower values (backward)
        let isPastLeftAndMovingLeft = dragOffset < maxOffsetLeft && endVelocity < 0
        let isPastRightAndMovingRight = dragOffset > maxOffsetRight && endVelocity > 0
        let isInRubberBand = isPastLeftAndMovingLeft || isPastRightAndMovingRight

        let shouldApplyInertia: Bool
        if isAtStartBoundary && endVelocity > 0 {
            // At lower bound and trying to go more backward (right) - don't apply inertia
            shouldApplyInertia = false
        } else if isAtEndBoundary && endVelocity < 0 {
            // At upper bound and trying to go more forward (left) - don't apply inertia
            shouldApplyInertia = false
        } else {
            shouldApplyInertia = abs(endVelocity) > 50
        }

        if shouldApplyInertia {
            applyInertia(velocity: endVelocity)
        } else if isInRubberBand {
            // Only animate snap-back if we're past boundaries
            animateSnapBack()
        } else {
            // Normal release - transition to idle without animation
            // Use transaction to prevent any implicit animations during state change
            var transaction = Transaction()
            transaction.disablesAnimations = true
            withTransaction(transaction) {
                state = .idle
                dragOffset = 0
            }
            endEditingSessionIfNeeded()
        }
    }

    /// Restores the wheel after UIKit or another recognizer interrupts the drag.
    /// A cancelled touch must not preserve editing state or a transient offset.
    private func dragCancelled() {
        cancelInteraction(shouldSnap: true)
    }

    /// Stops both touch-driven motion and post-touch inertia. This is also the
    /// handoff point used when another timeline control starts interacting.
    private func cancelInteraction(shouldSnap: Bool) {
        cancelAnimation()

        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            state = .idle
            dragOffset = 0
            velocity = 0
        }

        if shouldSnap { snapToNearestStep() }
        endEditingSessionIfNeeded()
    }

    private func beginEditingSessionIfNeeded() {
        guard !isEditingSessionActive else { return }
        isEditingSessionActive = true
        onEditingChanged?(true)
    }

    private func endEditingSessionIfNeeded() {
        guard isEditingSessionActive else { return }
        isEditingSessionActive = false
        onEditingChanged?(false)
    }

    private func cancelAnimation() {
        let timer = animationTimer
        animationTimer = nil
        timer?.cancel()
    }

    private func animateSnapBack() {
        // 🎯 Use ACTIVE bounds (dynamic if provided, otherwise static)
        let currentBounds = activeBounds
        let currentStepCount = activeStepCount

        // 🎯 BIDIRECTIONAL: Clamp dragStartValue to current bounds
        let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, dragStartValue))

        // Animate back from rubber-band state to boundary
        let startStepIndex = Int((clampedDragStart - currentBounds.lowerBound) / V(step))

        // Original direction: drag LEFT (negative) = forward, drag RIGHT (positive) = backward
        let maxOffsetLeft = -CGFloat(max(0, currentStepCount - 1 - startStepIndex)) * style.tickSpacing
        let maxOffsetRight = CGFloat(startStepIndex) * style.tickSpacing

        // Calculate target offset (clamp to valid range)
        let targetOffset: CGFloat
        if dragOffset < maxOffsetLeft {
            targetOffset = maxOffsetLeft
        } else if dragOffset > maxOffsetRight {
            targetOffset = maxOffsetRight
        } else {
            targetOffset = dragOffset
        }

        let startOffset = dragOffset
        let offsetDelta = targetOffset - startOffset

        if abs(offsetDelta) < 1 {
            state = .idle
            dragOffset = 0
            snapToNearestStep()
            endEditingSessionIfNeeded()
            return
        }

        state = .decelerating
        let snapDuration: TimeInterval = 0.2

        animationTimer = VSynchedTimer(duration: snapDuration, animations: { progress, _ in
            let t = CGFloat(progress / snapDuration)
            let eased = 1 - pow(1 - t, 3)
            self.dragOffset = startOffset + offsetDelta * eased
        }, completion: { completed in
            guard completed else { return }
            self.state = .idle
            self.dragOffset = 0
            self.snapToNearestStep()
            self.endEditingSessionIfNeeded()
        })
    }

    // MARK: - Inertia

    private func applyInertia(velocity: CGFloat) {
        state = .decelerating

        let friction: CGFloat = 0.97
        let minVelocity: CGFloat = 20

        var currentVelocity = velocity
        var currentOffset = dragOffset

        animationTimer = VSynchedTimer(duration: 3.0, animations: { progress, deltaTime in
            // 🎯 Query ACTIVE bounds on each frame for dynamic sync boundaries
            let currentBounds = self.activeBounds
            let currentStepCount = self.activeStepCount

            // 🎯 CRITICAL FIX: If dragStartValue was out of bounds, reset everything
            let wasDragStartOutOfBounds = self.dragStartValue < currentBounds.lowerBound || self.dragStartValue > currentBounds.upperBound
            if wasDragStartOutOfBounds {
                // Reset drag start to valid bounds and recalculate offset
                self.dragStartValue = max(currentBounds.lowerBound, min(currentBounds.upperBound, self.dragStartValue))
                currentOffset = 0  // Reset offset since we've corrected dragStartValue
                currentVelocity = 0  // Stop movement
            }

            let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, self.dragStartValue))
            let startStepIndex = Int((clampedDragStart - currentBounds.lowerBound) / V(self.step))

            // Original direction: drag LEFT (negative) = forward, drag RIGHT (positive) = backward
            let maxOffsetLeft = -CGFloat(max(0, currentStepCount - 1 - startStepIndex)) * self.style.tickSpacing
            let maxOffsetRight = CGFloat(startStepIndex) * self.style.tickSpacing

            currentVelocity *= friction

            let frameOffset = currentVelocity * CGFloat(deltaTime)
            currentOffset += frameOffset

            var hitBoundary = false

            // 🎯 HARD CLAMP: Always ensure offset stays within bounds
            // Negative offset = forward (left), positive offset = backward (right)
            if currentOffset < maxOffsetLeft {
                currentOffset = maxOffsetLeft
                if currentVelocity < 0 {
                    currentVelocity = 0
                    hitBoundary = true
                }
            } else if currentOffset > maxOffsetRight {
                currentOffset = maxOffsetRight
                if currentVelocity > 0 {
                    currentVelocity = 0
                    hitBoundary = true
                }
            }

            self.dragOffset = currentOffset

            // Original direction: negative offset = forward (higher values)
            let stepsDelta = Int((-currentOffset / self.style.tickSpacing).rounded())
            let currentIndex = max(0, min(currentStepCount - 1, startStepIndex + stepsDelta))

            // Calculate new value
            let newValue = currentBounds.lowerBound + V(currentIndex) * V(self.step)

            // 🎯 HARD CLAMP: Always clamp value to bounds
            let finalValue = max(currentBounds.lowerBound, min(currentBounds.upperBound, newValue))

            // Original direction: negative velocity = forward (toward upper bound)
            // positive velocity = backward (toward lower bound)
            if finalValue <= currentBounds.lowerBound && currentVelocity > 0 {
                hitBoundary = true
                currentVelocity = 0
            } else if finalValue >= currentBounds.upperBound && currentVelocity < 0 {
                hitBoundary = true
                currentVelocity = 0
            }

            if currentIndex != self.previousStepIndex {
                self.previousStepIndex = currentIndex

                if self.value != finalValue {
                    self.value = finalValue
                    self.onStep?(finalValue)
                }
            }

            if abs(currentVelocity) < minVelocity || hitBoundary {
                self.animationTimer?.cancel()
                self.finalizeDeceleration()
            }

        }, completion: { completed in
            if completed {
                self.finalizeDeceleration()
            }
        })
    }

    private func finalizeDeceleration() {
        // 🎯 Use ACTIVE bounds for final snap
        let currentBounds = activeBounds

        // 🎯 BIDIRECTIONAL: Clamp values to current bounds
        let clampedDragStart = max(currentBounds.lowerBound, min(currentBounds.upperBound, dragStartValue))
        let targetValue = snappedValue
        let clampedTarget = max(currentBounds.lowerBound, min(currentBounds.upperBound, targetValue))

        let targetIndex = Int(((clampedTarget - currentBounds.lowerBound) / V(step)).rounded())
        let startStepIndex = Int((clampedDragStart - currentBounds.lowerBound) / V(step))
        let targetOffset = -CGFloat(targetIndex - startStepIndex) * style.tickSpacing

        let snapOffset = targetOffset - dragOffset

        if abs(snapOffset) > 1 {
            let startOffset = dragOffset
            let snapDuration: TimeInterval = 0.15

            animationTimer = VSynchedTimer(duration: snapDuration, animations: { progress, _ in
                let t = CGFloat(progress / snapDuration)
                let eased = 1 - pow(1 - t, 3)
                self.dragOffset = startOffset + snapOffset * eased
            }, completion: { completed in
                guard completed else { return }
                self.state = .idle
                self.dragOffset = 0
                self.value = clampedTarget
                self.endEditingSessionIfNeeded()
            })
        } else {
            state = .idle
            dragOffset = 0
            value = clampedTarget
            endEditingSessionIfNeeded()
        }
    }

    private func snapToNearestStep() {
        // 🎯 BIDIRECTIONAL: Clamp snapped value to current bounds
        let currentBounds = activeBounds
        let snapped = snappedValue
        let clampedSnapped = max(currentBounds.lowerBound, min(currentBounds.upperBound, snapped))
        if value != clampedSnapped {
            value = clampedSnapped
            onStep?(clampedSnapped)
        }
    }
}

// MARK: - Haptics

/// One click for each step while the finger counts them out. A quick drag passes a step every few
/// milliseconds: clicks that close together blur into a buzz, so it stays silent, and so does inertia.
/// The generator lives as long as the wheel, because a new one starts cold and clicks late.
@MainActor
private final class WheelHaptics {
    private static let mostStepsPerSecond: CGFloat = 14
    private lazy var generator = UISelectionFeedbackGenerator()

    func prepare() { generator.prepare() }

    func step(velocity: CGFloat, spacing: CGFloat) {
        guard abs(velocity) <= spacing * Self.mostStepsPerSecond else { return }
        generator.selectionChanged()
        generator.prepare()
    }
}

// MARK: - Triangle Shape

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}
