//
//  ViewController.swift
//  M5Segue_Goodman
//
//  Created by Goodman, Dakota K. on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {

    
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var statusLabel: UILabel!
    
    @IBAction func actionSegue(_ sender: Any) {
        statusLabel.text = "Action Segue Triggered"
        
    }
    
    @IBAction func manualSegue(_ sender: Any) {
        statusLabel.text = "Manual Segue Triggered"
        performSegue(withIdentifier:"Manual Segue", sender: self)
    }
    
    @IBAction func programmaticNavigation(_ sender: Any) {
        statusLabel.text = "Programmatic Navigation Triggered"
        //Alert
        guard let name = nameField.text, !name.isEmpty else{
           let alert = UIAlertController(title: "Hold on!", message: "Please enter your name.", preferredStyle: .alert)
            let action = UIAlertAction(title: "OK", style: .default)
            alert.addAction(action)
            present(alert, animated: true)
            return
        }
        let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil)
        
        guard let vc = sb.instantiateViewController(withIdentifier: "SecondViewController") as? SecondViewController else{
            return
        }
        vc.recievedTitle = "Programmatic"
        vc.recievedName = name
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
        if let dest = segue.destination as?  SecondViewController{
            if let id = segue.identifier {
                dest.recievedTitle = id
            } else{
                dest.recievedTitle = "No ID"
            }
            if let name = nameField.text{
                dest.recievedName = name
            }else{
                dest.recievedName = "No Name"
            }
        }
    }
    
    @IBAction func unwindToFirstVC(_ sender: UIStoryboardSegue){
        statusLabel.text = "Unwind to FirstVC"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameField.layer.cornerRadius = 12
        nameField.clipsToBounds = true
        nameField.layer.borderWidth = 1
        //nameField.layer.borderColor = UIColor.red.cgColor
        
        statusLabel.layer.cornerRadius = 12
        statusLabel.clipsToBounds = true
        statusLabel.layer.borderWidth = 1
    }


}

