//
//  readDisplayJsonData.swift
//  FileMngmt2
//
//  Created by Quincy Crittendon on 11/18/24.
//
import Foundation



var records = [Record]()

func readDisplayTableJson() -> [Record]? {
    let fileName = "testDocument.json"
    let filePath = "/Users/quincycrittendon/Desktop/OperatingSystemsClass/FileMngmt2"
    // Full URL
    let fileFullURL = URL(fileURLWithPath: filePath).appendingPathComponent(fileName)
    
    do {
        // Read the data from the file
        let data = try Data(contentsOf: fileFullURL)
        
        // Decode the data into an array of 'Record' objects
        let decoder = JSONDecoder()
        records = try decoder.decode([Record].self, from: data)
        
        // Return the decoded records
        return records
    } catch {
        print("Error reading or decoding JSON: \(error.localizedDescription).")
        return nil
    }
}
