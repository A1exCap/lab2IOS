//
//  ContentView.swift
//  lab2
//
//  Created by ІПЗ-31/2 on 04.12.2026.
//

import SwiftUI

enum OperatingSystem: String {
    case iOS = "iOS"
    case Android = "Android"
    case WindowsPhone = "Windows Phone"
}

struct Phone {
    let model: String
    let manufacturer: String
    let storage: Int?
    let operatingSystem: OperatingSystem?
    
    func printDescription() {
        let storageText = storage != nil ? "\(storage!) GB" : "not specified"
        let osText = operatingSystem?.rawValue ?? "not specified"
        
        print("Model: \(model) | Manufacturer \(manufacturer) | Stortage \(storageText) | OS: \(osText)")
    }
}

func phoneDescription(phone: Phone) {
    let storageText = phone.storage != nil ? "\(phone.storage!) GB" : "not specified"
    let osText = phone.operatingSystem?.rawValue ?? "not specified"
    
    print("Model: \(phone.model) | Manufacturer \(phone.manufacturer) | Stortage \(storageText) | OS: \(osText)")
}

class User {
    let name: String
    var phone: Phone?
    
    init(name: String, phone: Phone? = nil) {
        self.name = name
        self.phone = phone
    }
    
    func showPhoneInfo() {
        if let userPhone = phone {
            print("User phone \(name):")
            userPhone.printDescription()
        }
        else {
            print("User \(name) does not have a phone")
        }
    }
}

let phones: [Phone] = [
    Phone(model: "iPhone 15 Pro", manufacturer: "Apple", storage: 256, operatingSystem: .iOS),
    Phone(model: "Pixel 8", manufacturer: "Google", storage: 128, operatingSystem: .Android),
    Phone(model: "Lumia 950", manufacturer: "Microsoft", storage: nil, operatingSystem: .WindowsPhone),
    Phone(model: "Prototype X", manufacturer: "Unknow", storage: nil, operatingSystem: nil)
]

print("=== List og phones ===")
for phone in phones {
    phoneDescription(phone: phone)
}


print("\n=== Users ===")
let user1 = User(name: "Olexiy", phone: phones[0])
let user2 = User(name: "Nazar", phone: nil)

user1.showPhoneInfo()
user2.showPhoneInfo()
