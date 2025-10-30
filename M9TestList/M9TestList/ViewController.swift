//
//  ViewController.swift
//  ProjectPresent
//
//  Created by Day, Drew S. on 10/28/25.
//

import UIKit

class ViewController: UIViewController {
    let members: [String] = ["Christian", "Trey", "Drew"]
    let projects: [String] = ["Front-End", "Back-End", "UI"]
    let previewUIs: [String] = ["View"]
    

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
}

extension ViewController: UITableViewDataSource{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        switch section{
        case 0:
            return members.count
        case 1:
            return projects.count
        case 2:
            return previewUIs.count
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("#2",#function, indexPath.row)
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell1", for: indexPath)
        switch indexPath.section{
        case 0:
            cell.textLabel?.text = "\(members[indexPath.row])"
        case 1:
            cell.textLabel?.text = "\(projects[indexPath.row])"
        case 2:
            cell.textLabel?.text = "\(previewUIs[indexPath.row])"
        default:
            break
        }
        return cell
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section{
        case 0:
            return "Members"
        case 1:
            return "Projects"
        case 2:
            return "PreviewUIs"
        default:
            return nil
        }
    }
    func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
        switch section{
        case 0:
            return "Members"
        case 1:
            return "Project Details"
        case 2:
            return "Preview UIs"
        default:
            return nil
        }
    }
}

extension ViewController: UITableViewDelegate{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.section{
        case 0:
            performSegue(withIdentifier: "segue1", sender: members[indexPath.row])
            print(members[indexPath.row])
        case 1:
            performSegue(withIdentifier: "segue2", sender: projects[indexPath.row])
            print(projects[indexPath.row])
        case 2:
            performSegue(withIdentifier: "segue3", sender: previewUIs[indexPath.row])
            print(members[indexPath.row])
        default:
            break
        }
    }
}
