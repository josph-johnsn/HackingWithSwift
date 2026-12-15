//
//  ContentView.swift
//  ViewsAnd Modifiers
//
//  Created by Joseph on 15/12/26.
//

import SwiftUI

/*
 1. why structs?
 - performance: no inheritance overhead
 - state isolation: structs are value types
*/

/*
2.
struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
		.background(.yellow)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(.red)
    }
}
*/

/*
 3. Why modifier order matters
 - because its a new view tree heirarchy
 ModifiedContent<
 ModifiedContent<
 Button<Text>,
 _BackgroundStyleModifier<Color>
 >,
 _FrameLayout
 >
 */

/*
 4. Why does SwiftUI use “some View” for its view type?
 - compiler knows return type, even if we don't
 ❌									✅
 struct ContentView: View {		|	struct ContentView: View {
	var body: View {			|		var body: Text {
		Text("Hello, world!")	|			Text("Hello, world!")
	}							|		}
 }								|	}
 -> here, first one doesnt work because Compiler doesnt
	know the 'type' of View. In second we specify, its Text
 -> we can't always specify exact view type (cumbursome)
	so we use 'some' View. one size fits all solution
 -> in VStack, it returns a TupleView containing the views in VStack
 -> when returning views directly from body property,
	SwiftUI uses @ViewBuilder attribute behind the scenes
	this silently wraps those views into a TupleView
 */

/*
 5. Conditional modifiers
	SwiftUI needs to build new render trees each time when
	we use a condition to show View or not, instead use ternary
	operator to minimise the 're-rendered' part of tree
 */

/*
 6. Environment modifiers
	these are applied to a container or group of views
	it is common to all those views. overriden by children
	views. so basically,
	View Modifiers: 1. Regular modifiers 		eg. blur()
					2. Environment modifiers	eg. font()
	regular modifiers are applied additionally rather
	than overriding like environment modifier
 */


/*
 7. Views as properties
	to keep body code clean
  - stored property
  - computed property
 */
struct ContentView: View {
	//stored property
	let motto1 = Text("something motto 1")
	let motto2 = Text("something motto 2")
	//computed property - but SwiftUI doesnt apply @ViewBuilder !!
	var motto3: some View {
		Text("motto3")
	}
	var motto4: some View {		//1. wrap it in a container
		VStack {//can use Group as well
			Text("motto4")
			Text("motto4.1")
		}
	}
	@ViewBuilder var motto5: some View {
		Text("motto5")			//2.annotate ViewBuilder yourself
		Text("motto5.1")		//'wraps' it in a TupleView
	}
	
	var body: some View {
		VStack {
			motto1
				.smallTitleStyle()
			motto2
			motto5
				.modifier(Title())
		}.watermarked(with: "joint deficit")
	}
}

/*
 8. View composition
	- refactor a part of the View as a separate view
	this creates a new node on SwiftUI's attribute graph
	which helps check view updates. more expensive in creation
	but more efficient in runtime
 */

/*
 9. Custom modifiers
	create a struct conforming to ViewModifier protocol
	has a func body() that accepts Content & returns 'some View'
	
 */
struct Title: ViewModifier {
	func body(content: Content) -> some View {
		content
			.font(.largeTitle)
			.padding()
			.background(.yellow)
			.clipShape(.capsule)
	}
}

//this helps easier to read code
struct SmallTitle: ViewModifier {
	func body(content: Content) -> some View {
		content
			.font(.title)
			.padding()
			.background(.blue)
			.clipShape(.rect)
	}
}

extension View {
	func smallTitleStyle() -> some View {
		modifier(SmallTitle())
	}
}

//using custom modifier to return whole new views
struct WaterMark: ViewModifier {
	var text: String
	func body(content: Content) -> some View {
		VStack {
			content
			Text(text)
				.font(.caption)
				.foregroundStyle(.white)
				.padding(5)
				.background(.black)
		}
	}
}

extension View {
	func watermarked(with text: String) -> some View {
		modifier(WaterMark(text: text))
	}
}

//TODO:  10. custom containers


#Preview {
    ContentView()
}
