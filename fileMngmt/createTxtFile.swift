import Foundation

func createTxtFile() {
    let fileName = "addressBook.txt"
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
    let fileURL = documentsURL.appendingPathComponent(fileName)
    
    let records = [
        "Greg,Kawell,1962-03-04,2052669082,123 Main St,Birmingham,AL,35229",
        "Grant,King,2004-03-17,2564973091,123 Main St,Athens,AL,35611",
        "Joe,Jones,1998-08-22,8592582000,234 Pain Ln,Chatanooga,TN,83992",
        "Kim,Kynes,1995-10-01,5893992045,345 Rain Dr,Knoxville,TN,55410",
        "Leif,Ericson,1968-05-19,9901948356,456 Grond Cir,Bloomington,MN,29330",
        "Boff,Cynchelli,1975-02-14,5438554901,567 Shilo Ter,Savage,MN,51033",
        "Johannes,Bach,1805-09-23,9903852661,678 Organ Way,Germantown,OR,99184",
        "Andrew,Lowerton,2012-06-05,6574773011,789 Paisley Park,Jacksonville,FL,37433",
        "Stephen,Sodenheim,1932-04-11,3594380392,199 8th Ave S,Pottstown,VA,22902",
        "Chuck,Norris,1978-12-24,1889436650,542 Harms Way,Chaska,ID,56660"
    ]
    
    do {
        let data = records.joined(separator: "\n")
        try data.write(to:fileURL, atomically: true, encoding: .utf8)
        print("File created and written @ \(fileURL.path)")
    } catch {
        print("Error writing to file: \(error)")
      }
}//
//  createTxtFile.swift
//  fileMngmt
//
//  Created by Grace Scott on 11/18/24.
//

