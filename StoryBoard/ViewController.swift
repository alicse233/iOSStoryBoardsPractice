//
//  ViewController.swift
//  StoryBoard
//
//  Created by Ali Nawaz on 2025-10-01.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var lable: UILabel!
    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var tf: UITextField!
    var clicktimes = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        lable.text = "Hola! \(clicktimes)"
        btn.setTitle("normmm", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        tf.becomeFirstResponder()
    }

    @IBAction func clicked(_ sender: UIButton) {
        clicktimes += 1
        var tfval = tf.text ?? ""
        lable.text = "Hola! \(tfval)"
        tf.resignFirstResponder()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        tf.resignFirstResponder()
    }
}

