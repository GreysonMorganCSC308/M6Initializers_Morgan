//
//  ViewController.swift
//  M6Initializers_Morgan
//
//  Created by Morgan, Ashley F. on 2/26/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    @IBAction func resultTapped(_ sender: Any) {
    }
    @IBOutlet weak var ageField: UITextField!
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var modeControl: UISegmentedControl!
    override func viewDidLoad() {
        super.viewDidLoad()
        resultLabel.text = "Try it out!"
        ageField.keyboardType = .numberPad
        // Do any additional setup after loading the view.
    }
    
    //Models
    class Person {
        var name: String
        var age: Int
        
        init(name: String, age: Int) {
            self.name = name
            self.age = age
        }
        
        convenience init() {
            self.init(name: "Anon", age: 0)
        }
        
        convenience init(name: String) {
            self.init(name: name, age: 0)
        }
        
        convenience init(name: String, using age: Int) {
            self.init(name: name, age: age)
        }
    }
    
    class ValidatedPerson {
        let name: String
        let age: Int
        
        init?(name: String, age: Int) {
            guard !name.isEmpty, age > 0 else {
                return nil
            }
            self.name = name
            self.age = age
        }
    }


}

