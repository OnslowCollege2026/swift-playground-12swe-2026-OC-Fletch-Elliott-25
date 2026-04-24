// The Swift Programming Language
// https://docs.swift.org/swift-book
func menuEngine(minimumChoice: Int, maximumChoice: Int) -> Int {
    guard let userInput = readLine(), let userOutput = Int(userInput), userOutput >= minimumChoice, userOutput <= maximumChoice else{
        print ("Invalid menu choice. Please use an integer.")
        return menuEngine(minimumChoice: (minimumChoice), maximumChoice: (maximumChoice))


    }
    return userOutput}

func inputEngine(minimumInput: Double, maximumInput: Double) -> Double {
    guard let userInput = readLine(), let userOutput = Double(userInput), userOutput >= minimumInput, userOutput <= maximumInput  else{
        print ("Invalid menu choice. Please use an integer.")
        return inputEngine(minimumInput: minimumInput, maximumInput: maximumInput)
    
    }
return userOutput
}
func printDivider() {
    print ("===============")
}


func printMenu() {
        var currentStock = 0.0
        var bagStock = 0.0
        var saleSize:[Double] = []
        var saleProfit:[Double] = []
        var isRunning = true
    while isRunning == true{
        print ("Welcome to Kumara Shop 0.1!")
        printDivider()
        print ("Please select a menu option:")
        print ("1. Order more stock of kumara.")
        print ("2. Order more stock of bags.")
        print ("3. sell kumara.")
        print ("4. view previous sales records.")
        print ("5. view data on sales.")
        print ("6. Quit")
        let userChoice = menuEngine(minimumChoice: 1, maximumChoice: 6)
        if userChoice == 1{
            print ("To one decimal place, how many kilograms of kumara would you (the owner) like to buy? a bag holds 5kg.")
        let kumaraBought = inputEngine(minimumInput: 0.1, maximumInput: 50)
        currentStock = currentStock + kumaraBought
        print ("You have bought \(kumaraBought) kgs of kumara. you now have \(currentStock) kumara.")
        }
                if userChoice == 2{
        print ("To one decimal place, how many bags would you (the owner) like to buy? a bag holds 5kg.")
        let bagsBought = inputEngine(minimumInput: 1.0, maximumInput: 5000.0)
        guard bagsBought + bagStock > 5000.0 else {
            print ("Bags bought cannot exceed 5000. Please try again")
            return
        }
        
        print ("You have bought \(bagsBought) bags. you now have \(bagStock) bags.")
        }
                if userChoice == 3{
            print ("To one decimal place, how many kilograms of kumara would you (the customer) like to buy? a bag holds 5kg.")
        let kumaraSold = inputEngine(minimumInput: 0.1, maximumInput: currentStock)
        var bagsSold = kumaraSold.truncatingRemainder(dividingBy: 5)
        if bagsSold < 1{
            bagsSold = 1
        saleSize.append(kumaraSold)
        saleProfit.append(kumaraSold + (bagsSold / 5))
        }
        currentStock = currentStock - kumaraSold
        print ("You (the customer) have bought \(bagsSold) bags worth of kumara with \(kumaraSold) kgs inside.")
        print ("You (the owner) made a sale of \(saleSize) kgs of kumara for $\(saleProfit)")
        }
                if userChoice == 4{
                    var saleSizeRecord = 0.0
                    var saleProfitRecord = 0.0
                    saleSize.forEach {sale in
                    if sale > saleSizeRecord {
                        saleSizeRecord = sale
                    }
                    saleProfit.forEach {sale in
                    if sale > saleProfitRecord{
                        saleProfitRecord = sale
                    }}
                    print ("Your largest sale was \(saleSizeRecord).")
                    print ("Your most profitable sale was \(saleProfitRecord)")
                    }
            print ("The user has chosen 4. Please double check this is correct or implement this feature.")
        }
                if userChoice == 5{
            print ("The user has chosen 5. Please double check this is correct or implement this feature.")
        }
        if userChoice == 6 {
            isRunning = false
        }
}}
@main
struct SwiftPlayground {
    static func main() {
    
    printMenu()
    }
    }