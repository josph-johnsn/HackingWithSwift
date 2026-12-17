//
//  Day32.swift
//  Animation
//
//  Created by Joseph on 17/12/26.
//
import SwiftUI

//if we apply multiple animation() modifiers, each one controls everything before it up to the next animation

/*
struct Day33: View {
	@State private var enabled = false
	
	//controlling animations stack
	var body: some View {
		Button("Tap Me") {
			enabled.toggle()
		}
		.frame(width: 200, height: 200)
		.background(enabled ? .blue : .red)
		.animation(nil, value: enabled)	//wow
		.foregroundStyle(.white)
		.clipShape(.rect(cornerRadius: enabled ? 60 : 0))
		.animation(.spring(duration: 1, bounce: 0.6), value: enabled)
	}
}
*/

/*
//gestures on views + animation
struct Day33: View {
	@State private var dragAmount = CGSize.zero
	
	var body: some View {
		LinearGradient(colors: [.yellow, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
			.frame(width: 200, height: 200)
			.clipShape(.rect(cornerRadius: 10))
			//.animation(.bouncy, value: dragAmount)	<- why this has no effect?
			.offset(dragAmount)
			.gesture(
				DragGesture()
					.onChanged { dragAmount = $0.translation }
					.onEnded { _ in
						withAnimation(.bouncy) {
							dragAmount = .zero
						}
					}
			)
			//.animation(.bouncy, value: dragAmount)
	}
}
*/

/*
struct Day33: View {
	//because String is a 'collection' of characters not an array of characters
	let letters = Array("Hello SwiftUI")
	
	@State private var enabled = false
	@State private var dragAmount = CGSize.zero
	
	var body: some View {
		HStack {
			ForEach(0..<letters.count, id: \.self) { num in
				Text(String(letters[num]))	//letters[num]: Character
					.padding(5)
					.font(.title)
					.background(enabled ? .blue : .red)
					.offset(dragAmount)
					.animation(.linear.delay(Double(num) / 20), value: dragAmount)
			}
			.gesture(
				DragGesture()
					.onChanged { dragAmount = $0.translation }	//access Gesture.Value
					.onEnded { _ in
						dragAmount = .zero
						enabled.toggle()
					}
			)
		}
	}
}
*/

/*
//transition is animation attached to lifecycle of Views
struct Day33: View {
	@State private var isShowingYellow = false
	
	var body: some View {
		VStack {
			Button("Tap Me") {
				withAnimation {
					isShowingYellow.toggle()
				}
			}
			if isShowingYellow {
				Rectangle()
					.fill(.yellow)
					.frame(width: 200, height: 200)
					.transition(.scale)
			//		.transition(.asymmetric(insertion: .scale, removal: .opacity))
			}
		}
	}
}
 */

struct Day33: View {
	@State private var isShowingRed = false
	//@State private var backToRed = false  <- idea not work because
										//		transition not animation
	var body: some View {
		ZStack {
			Rectangle()
				.fill(.blue)
				.frame(width: 200, height: 200)
			
			if isShowingRed {
				Rectangle()
					//.fill(backToRed ? .red : .blue)
					.fill(.red)
					.frame(width: 200, height: 200)
					.transition(.pivot)
			}
		}
		.onTapGesture {
			withAnimation {
				isShowingRed.toggle()
				//backToRed.toggle()
			}
		}
	}
}

struct CornerRotateModifier: ViewModifier {
	let amount: Double
	let anchor: UnitPoint	//normalised to View bounds 0.0-1.0
	
	func body(content: Content) -> some View {
		content
			.rotationEffect(.degrees(amount), anchor: anchor)
			.clipped()
	}
}

//TODO: understand this part
extension AnyTransition {
	static var pivot: AnyTransition {
		.modifier(
			active: CornerRotateModifier(amount: -90, anchor: .topLeading),
			identity: CornerRotateModifier(amount: 0, anchor: .topLeading)
		)
	}
}




#Preview {
    Day33()
}

