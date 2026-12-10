import Playgrounds

//Day 6 – Loops, summary, and checkpoint 3

#Playground {
	var platforms = ["iOS", "macOS", "tvOS", "watchOS"]
	for rubberDuck in platforms {
		print("Item is \(rubberDuck)")
	}
	for i in 1...4 {
		print("5 x \(i)")
	}
	var roll = 0
	while roll != 6 {
		roll = Int.random(in: 1...6)
		print("rolled a \(roll)")
	}
	print("got it")
	//
	//continue - skips current loop
	//break - skips all remaining loops
	let scores = [1, 8, 4, 3, 0, 5, 2]
	var count = 0
	loopLabel: while true {			//labeled statement
		if scores.randomElement() == 0 {
			break loopLabel
		}
		count += 1
		continue		//useless because endless loop
	}
	print("\(count) times")
	
	//checkpoint 3
	for i in 1...100 {
		if (i % 15 == 0) {print("FizzBuzz")}
		else if (i % 5 == 0) {print("Buzz")}
		else if (i % 3 == 0) {print("Fizz")}
		else {print(i)}
	}
}


