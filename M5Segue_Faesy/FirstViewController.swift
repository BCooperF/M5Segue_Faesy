//
//  ViewController.swift
//  M5Segue_Faesy
//
//  Created by Faesy, Bradley C. on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {

	@IBOutlet weak var nameField: UITextField!
	@IBOutlet weak var statusLabel: UILabel!
	
	@IBAction func manualSague(_ sender: Any) {
		statusLabel.text = "Manual Segue Triggered"
		performSegue(withIdentifier: "Manual Segue", sender: self)
	}
	
	@IBAction func programmaticNavigation(_ sender: Any) {
		statusLabel.text = "Programmatic Triggered"
	}
	
	@IBAction func actionSague(_ sender: Any) {
		statusLabel.text = "Action Segue Triggered"
		//UI Alert
		guard let name = nameField.text, !name.isEmpty else{
			let alert = UIAlertController(title: "Hold On", message: "Please Enter Your Name", preferredStyle: .alert)
			let action = UIAlertAction(title: "OK", style: .default)
			alert.addAction(action)
			present(alert, animated: true)
			return
		}
		
	}
	
	let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil)
	guard let vc = sb.instantiateViewController(withIdentifier: "SecondViewController") as? SecondViewController else{
		return
	}
	vc.recievedTitle = "Programmatic"
	vc.recievedName = name
	
	@IBAction func  unwindToFirst(_ sender: UIStoryboardSegue){
		statusLabel.text = "unwind to First"
	}
	
	override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
		if let dest = segue.destination as? SecondViewController{
			if let id = segue.identifier {
				dest.recievedTitle = id
			}else{
				dest.recievedTitle = "No ID"
			}
			if let name = nameField.text {
				dest.recievedName = name
			}else{
				dest.recievedName = "Mo Name"
			}
		}
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		nameField.layer.cornerRadius = 10
		nameField.clipsToBounds = true
		
		statusLabel.layer.cornerRadius = 10
		statusLabel.clipsToBounds = true
	}
}

class SecondViewController: UIViewController {

	@IBOutlet weak var titleLabel: UILabel!
	@IBOutlet weak var nameLabel: UILabel!
	@IBOutlet var backgroundImageView: UIImageView!
	@IBAction func imageButton(_ sender: Any) {
		backgroundImageView.image = UIImage(named: "calculator")
	}
	
	var recievedTitle: String = "Second Page"
	var recievedName : String = "Unknown"
	
	override func viewDidLoad() {
		super.viewDidLoad()
		titleLabel.text = recievedTitle
		nameLabel.text = recievedName
	}
}
