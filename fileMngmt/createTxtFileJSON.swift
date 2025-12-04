import Foundation

struct addressBookColumns: Codable {
    let fName: String
    let lName: String
    let bDay: String
    let phoneNum: Int
    let streetAddress: String
    let city: String
    let state: String
    let zipCode: Int
}

let allTenAddresses = [
    addressBookColumns(fName: "Greg", lName: "Kawell", bDay: "1962-30-04", phoneNum: 2052559082, streetAddress: "123 Main St", city: "Birmingham", state: "AL", zipCode: 35229),
    addressBookColumns(fName: "Joe", lName: "Jones", bDay: "1998-08-22", phoneNum: 8592582000, streetAddress: "345 Rain Dr", city: "Chatanooga", state: "TN", zipCode: 83992),
    addressBookColumns(fName: "Kim", lName: "Kynes", bDay: "1995-10-01", phoneNum: 5893992045, streetAddress: "345 Rain Dr", city: "Knoxville", state: "TN", zipCode: 55410),
    addressBookColumns(fName: "Leif", lName: "Ericson", bDay: "1968-05-19", phoneNum: 9901948356, streetAddress: "456 Grond Cir", city: "Bloomington", state: "MN", zipCode: 29330),
    addressBookColumns(fName: "Boff", lName: "Cynchelli", bDay: "1975-02-14", phoneNum: 5438554901, streetAddress: "567 Shilo Ter", city: "Savage", state: "MN", zipCode: 51033),
    addressBookColumns(fName: "Johannes", lName: "Bach", bDay: "1805-09-23", phoneNum: 9903852661, streetAddress: "678 Organ Way", city: "Germantown", state: "OR", zipCode: 91184),
    addressBookColumns(fName: "Andrew", lName: "Lowerton", bDay: "2012-06-05", phoneNum: 6574773011, streetAddress: "789 Paisley Park", city: "Jacksonville", state: "FL", zipCode: 37433),
    addressBookColumns(fName: "Stephen", lName: "Sodenheim", bDay: "1932-04-11", phoneNum: 3594380392, streetAddress: "199 8th Ave S", city: "Pottstown", state: "VA", zipCode: 22902),
    addressBookColumns(fName: "Chuck", lName: "Norris", bDay: "1978-12-24", phoneNum: 1889436650, streetAddress: "542 Harms Way", city: "Chaska", state: "ID", zipCode: 56660)
]

func createTxtFileJSON() {
    //construct a file and a file path using file manager
    let fileName = "readingListData.json"
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
    let fileURL = documentsURL.appendingPathComponent(fileName)
    
    do {
        let jsonEncoder = JSONEncoder()
        jsonEncoder.outputFormatting = .prettyPrinted
        let jsonData = try jsonEncoder.encode(allTenAddresses)
        
        // Save jsonData to a file
        try jsonData.write(to: fileURL)
        print("JSON file created and written at \(fileURL.path)")
    } catch {
        print("Error encoding data: \(error)")
    }
}
