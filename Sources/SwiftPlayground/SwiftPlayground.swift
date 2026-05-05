// The Swift Programming Language
// https://docs.swift.org/swift-book

/// This function prints the menu and lets the user make a choice from it.
/// Parameters:
/// minimumChoice - The minimum choice the user can make from the menu.
/// maximumChoice - The maximum choice the user can make from the menu.
/// Returns - The choice that the user chose from the menu.
func menuEngine(minimumChoice: Int, maximumChoice: Int) -> Int {
    guard let userInput = readLine(), let userOutput = Int(userInput), userOutput >= minimumChoice, userOutput <= maximumChoice else{
        print ("Invalid menu choice. Please use an integer.")
        return menuEngine(minimumChoice: (minimumChoice), maximumChoice: (maximumChoice))


    }
    return userOutput}

///This function handles user input for kumara safely by turning numbers into doubles.
/// Parameters:
/// minimumInput - The minimum input the user can make.
/// maximumInput - The maximum input the user can make.
/// Returns - The input from the user, turned into a double.
func inputEngine(minimumInput: Double, maximumInput: Double) -> Double {
    guard let userInput = readLine(), let userOutput = Double(userInput), userOutput >= minimumInput && userOutput <= maximumInput  else{
        print ("Invalid menu choice. Please use an integer.")
        return inputEngine(minimumInput: minimumInput, maximumInput: maximumInput)
    
    }
return userOutput
}
///This function prints a divider to make the output nicer to look at.
/// Returns - A divider.
func printDivider() {
    print ("===============")
}

///This function prints the menu and calls upon the menuEngine function for a user input.
/// Returns - the user input from the menuEngine function.
func createMenu() -> Int {
        print ("Welcome to Kumara Shop 0.1!")
        printDivider()
        print ("Please select a menu option:")
        print ("1. Order more stock of kumara.")
        print ("2. sell kumara.")
        print ("3. view sale logs.")
        print ("4. view sale records.")
        print ("5. Quit")
        let userChoice = menuEngine(minimumChoice: 1, maximumChoice: 6)
        return userChoice
}

@main
struct SwiftPlayground {
    static func main() {
// sets up variables for the current stock of kumara in kgs, the current sale in both int and double, and arrays of sale sizes and profits.
                    var currentStock = 0.0
        var currentSale = 0
        var currentSaleDouble = 0.0
        var saleSizes: [Double] = []
        var saleProfits: [Double] = []
    
    //sets up a while loop that ends the program when the below variable is made false.
    var isRunning = true
    while isRunning == true{

    //repeatedly shows the main menu for the program and makes the user choose an option.
        let userChoice = createMenu()

        //If the user chose option 1: buy kumara, the program will go through the process of ordering kumara.
            if userChoice == 1{
                print ("Option 1. Buy stock selected.")
                print ("You currently have \(currentStock) kgs of kumara.")
//asks the user how much kumara they want to order and lets them choose.
        print ("To one decimal place, how many kilograms of kumara would you (the owner) like to buy? a bag holds 5kg.")
        let kumaraBought = inputEngine(minimumInput: 0.1, maximumInput: 50)
                
                //if the amount of kumara ordered is too large or too small, the program prints an error message and asks them to try again.
                if kumaraBought < 0.1{
            print ("Error: Kumara requested is too small. If you want to log a delivery, please enter option 1.")
        }
        if kumaraBought > 50 {
            print ("Error: Kumara requested will not fit in bin. Please try a smaller amount of kumara.")}
        else{
        
        //if the kumara bought is acceptable, the program will add the kumara to the total stock.
                currentStock = currentStock + kumaraBought
        print ("You have ordered \(kumaraBought) kgs of kumara. you now have \(currentStock) kgs of kumara.")
        }
        }
        
               //If the user chose option 2: sell kumara, the program will go through the process of selling kumara.
        if userChoice == 2{
                            print ("Option 2. sell kumara selected.")
                //increases the number of sales for data collection purposes.
                print ("You currently have \(currentStock) kgs of kumara.")
            currentSale = currentSale + 1
            currentSaleDouble = currentSaleDouble + 1
//asks the user how much kumara they want to buy and lets them choose.
                        print ("To one decimal place, how many kilograms of kumara would you (the customer) like to buy? a bag holds 5kg.")
        let kumaraSold = inputEngine(minimumInput: 0.0, maximumInput: 50)
               //if the amount of kumara bought is too large or too small, the program prints an error message and asks them to try again. The program will place them into the main menu to avoid soft-locking the user from having 0 kumara in the bin.
        if kumaraSold < 0.1{
            print ("Error: Kumara requested is too small. If you want to log a delivery, please enter option 1.")
        }


        if kumaraSold > currentStock {
            print ("Error: Kumara requested exceeds current stock. Please try a smaller amount of kumara or wait for another delivery.")}
        
                //if the amoung of kumara is acceptable, the code bags the kumara, makes a note of the size and profit and gives them their charge.
        var bagsSold = kumaraSold / 5
        if bagsSold < 1{
            bagsSold = 1
        }
                saleSizes.append(kumaraSold)
        saleProfits.append((kumaraSold * 3) + ((bagsSold) / 5))
        currentStock = currentStock - kumaraSold
        print ("You (the customer) have bought \(bagsSold) bags worth of kumara with \(kumaraSold) kgs inside.")
        print ("You (the owner) made a sale of \(kumaraSold) kgs of kumara for $\((kumaraSold * 3)+(bagsSold / 5))")
        }

       //If the user chose option 3: view sale logs, the program will go through the process of showing the user their sale logs.
                if userChoice == 3{
                    print ("Option 3: view sale logs selected.")
        //If the user has not made a sale, the code tells them to go back and sell some kumara before going here.
                    if currentSale < 1{
                        print ("Error: no data. Please make a sale before you view any data")
                    }else{
        //If the user has made a sale, the program will show them every sale the user has made.
                    (0...currentSale - 1).forEach {sale in
                    print ("Sale \(sale + 1): \(saleSizes[sale])kgs of kumara, $\(saleProfits[sale])")}


        }}
        //If the user chose option 4: view sale records, the program will go through the process of viewing their sale records.
        if userChoice == 4{
        print ("Option 4: view sale records selected.")
print ("========")
        //Creates new variables for the record of sale size and record of sale profit.
                    var saleSizeRecord = 0.0
                    var saleProfitRecord = 0.0
        //Goes through the sale logs and compares them to the current record. If the sale is larger, the program will replace their new record.            
                    (0...currentSale - 1).forEach {sale in
                    if saleSizes[sale] > saleSizeRecord {
                        saleSizeRecord = saleSizes[sale]
                    }
                    (0...currentSale - 1).forEach {sale in
                    if saleProfits[sale] > saleProfitRecord{
                        saleProfitRecord = saleProfits[sale]
                    }}
                    
}
        //Shows the user their records.
        print ("Your largest sale was \(saleSizeRecord).")
                    print ("Your most profitable sale was \(saleProfitRecord)")
        }
        //If the user's choice is 5: Shut down, the program will shut down.
        if userChoice == 5 {
                                print ("Goodbye.")
                    isRunning = false}
        }
                } }
