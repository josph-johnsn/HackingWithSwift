import Playgrounds

//Day 5 – If, switch, and the ternary operator

#Playground {
	
	//if statements
	var username = "joey"
	if username.count == 0 {	//slow, counts each character
		username = "Anonymous"
	}
	if username.isEmpty {		//fast, counts storage byte size
		username = "Anonymous"
	}
	
	let a = false
	let b = true
	
	if a {
		print("code for a")
	} else if b {
		print("code for b")
	} else {
		print("a & b are false")
	}
	
	let temp = 25
	if temp > 20 {
		if temp < 30 {
			print("above 20 but below 30")
		}
	}
	
	if temp > 20 && temp < 30 {
		print("above 20 but below 30")
	}
	
	let userAge = 14
	let hasConsent = true
	if userAge >= 18 || hasConsent {
		print("you can")
	}
	
	enum TransportOption {
		case airplane, heli, cycle, car, scooter
	}
	let transport = TransportOption.airplane
	if transport == .airplane || transport == .heli {
		print("flying")
	} else if transport == .scooter {
		print("2 wheels + engine")
	} else if transport == .car {
		print("4 wheels + engine")
	} else {
		print("peddle time")
	}
	
	//switch statements
	enum Weather {
		case sun, rain, wind, snow, unknown
	}
	
	let forecast = Weather.sun
	//executes first match and exits
	switch forecast {
	case .sun:
		print("sunny")
	case .rain:
		print("rainy")
	default:
		print("whatever is left")
	}
	
	//fallthrough executes next case
	let day = 5
	print("My true love gave to me ...")
	switch day {
	case 5:
		print("5 golden rings")
		fallthrough
	case 4:
		print("4 calling birds")
		fallthrough
	case 3:
		print("3 french hens")
		fallthrough
	case 2:
		print("2 turtle doves")
		fallthrough
	default:
		print("and a partridge in a pear tree")
	}
	
	//ternary operator - WTF
	let hour = 23
	print(hour < 12 ? "before noon" : "after noon")
	//ternary helpful for SwiftUI situations
}
