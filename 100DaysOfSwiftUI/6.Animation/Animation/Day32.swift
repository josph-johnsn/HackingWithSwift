//
//  Day32.swift
//  Animation
//
//  Created by Joseph on 17/12/26.
//
import SwiftUI

/*
 1. implicit animations		.animation		|
 2.  animations on bindings					|- types of animations
 3. explicit animations		withAnimation{}	|
 */


/*
struct Day32: View {
	@State private var animationAmount = 1.0
	
    var body: some View {
	//implicit animations
		Button("Tap Me") {
			//animationAmount += 1
		}
		.padding(50)
		.background(.red)
		.foregroundStyle(.white)
		.clipShape(.circle)
		.opacity(1.0)
	//customising animations
		.overlay(
			Circle()
				.stroke(.red)
				.scaleEffect(animationAmount)
				.opacity(2 - animationAmount)
				.animation(
					.easeInOut(duration: 1)
					.repeatForever(autoreverses: false),
					value: animationAmount
				)
		)
		.onAppear {
			animationAmount = 2
		}
	//customising animations
		//value is the thing animation is trigger by
		//.animation(.linear, value: animationAmount)
		//.animation(.spring(duration: 1, bounce: 0.9), value: animationAmount)
		//.animation(.easeInOut(duration: 2), value: animationAmount)
		/*.animation(
			.easeInOut(duration: 2)
			.repeatForever(autoreverses: true),
			value: animationAmount
		)*/
    }
}
 */

/*
//animationg bindings
struct Day32: View {
	@State private var animationAmount = 1.0
	
	var body: some View {
		print(animationAmount)
		return VStack {
			Stepper("Scale amount", value: $animationAmount.animation(.easeInOut(duration: 2)), in: 1...10)
			
			Spacer()
			
			Button("Tap Me") {
				animationAmount += 1
			}
			.padding(40)
			.background(.red)
			.foregroundStyle(.white)
			.clipShape(.circle)
			.scaleEffect(animationAmount)
		}.padding(60)
	}
}
 */

/*
//explicit animations
struct Day32: View {
	@State private var animationAmount = 0.0
	
	var body: some View {
		Button("Tap Me") {
			withAnimation(.easeIn(duration: 1)) {
				animationAmount += 360
			}
		}
		.padding(50)
		.background(.red)
		.foregroundStyle(.white)
		.clipShape(.circle)
		.rotation3DEffect(.degrees(animationAmount), axis: (x: 1, y: 1, z: 1))
	}
}
*/

/*
 //implicit animation
struct Day32: View {
	@State private var animationAmount = 0.0
	
	var body: some View {
		Button("Tap") {
			animationAmount += 360
		}
		.padding(50)
		.background(.red)
		.foregroundStyle(.white)
		.clipShape(.circle)
		.rotation3DEffect(.degrees(animationAmount), axis: (x: 0, y: 1, z: 0))
		.animation(.default, value: animationAmount)
	}
}
 */


// whaaaa ...
struct Day32: View {
	@State private var animationAmount = 0.0
	
	var body: some View {
		Button("Tap") {
			$animationAmount.animation(.easeIn(duration: 1)).wrappedValue += 360
		}
		.padding(50)
		.background(.red)
		.foregroundStyle(.white)
		.clipShape(.circle)
		.rotation3DEffect(.degrees(animationAmount), axis: (x: 0, y: 1, z: 0))
	}
}



#Preview {
    Day32()
}

