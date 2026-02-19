//
//  ViewController.swift
//  Birthdays
//
//  Created by Valeriya Marchenko on 09.12.2024.
//

import UIKit
import Foundation
import CoreData
import UserNotifications

class AddBirthdayViewController: UIViewController {
    
    // MARK: - Properties
    
    @IBOutlet var firstNameTextField: UITextField!
    @IBOutlet var lastNameTextField: UITextField!
    @IBOutlet var birthdatePicker: UIDatePicker!
    
    
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        birthdatePicker.maximumDate = Date()
        // Do any additional setup after loading the view.
    }
    
    // MARK: - Methods
    
    @IBAction func saveTapped(_ sender: UIBarButtonItem) {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        print("The button has been tapped")
        let firstName = firstNameTextField.text ?? ""
        let lastName = lastNameTextField.text ?? ""
        let birthday = birthdatePicker.date as Date
        //let appDelegate = UIApplication.shared.delegate as! AppDelegate
        //let context = appDelegate.persistentContainer.viewContext
        let newBirthday = Birthday(context: context)
        newBirthday.firstName = firstName
        newBirthday.lastName = lastName
        newBirthday.birthdate = birthday as Date
        newBirthday.birthdayId = UUID().uuidString
        
        if let uniqueId = newBirthday.birthdayId {
            print("birthdayId: \(uniqueId)")
            
            do {
                try context.save()
            } catch let error {
                print("Could not save: \(error).")
            }
        }
        
        dismiss(animated: true, completion: nil)
        print("Date has been saved")
        print("My first name: \(String(describing: newBirthday.firstName))")
        print("My last name: \(String(describing: newBirthday.lastName))")
        print("My birthday: \(String(describing: newBirthday.birthdate))")
    }
    @IBAction func cancelTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
}
