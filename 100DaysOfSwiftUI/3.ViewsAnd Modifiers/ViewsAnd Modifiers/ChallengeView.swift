//
//  ChallengeView.swift
//  ViewsAnd Modifiers
//
//  Created by Joseph on 15/12/26.
//

import SwiftUI

struct ChallengeView: View {
	var body: some View {
		Text("Hi")
			.largeBlueFont()
	}
}

struct LargeBlueFont: ViewModifier {
	func body(content: Content) -> some View {
		content
			.font(.largeTitle)
			.bold()
			.foregroundStyle(.blue)
	}
}

extension View {
	func largeBlueFont() -> some View {
		modifier(LargeBlueFont())
	}
}

#Preview {
	ChallengeView()
}
