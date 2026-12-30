//
//  TaskListViewController.swift
//  ScavengerHunt
//
//  Created by Ena  on 9/7/26.
//

import UIKit

class TaskListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    var tasks: [Task] = sampleTasks   // THIS LINE IS REQUIRED

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
        tableView.reloadData()        // THIS LINE IS REQUIRED
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count            // MUST NOT BE 0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath)
        let task = tasks[indexPath.row]

        cell.textLabel?.text = task.title
        cell.detailTextLabel?.text = task.isCompleted ? "Completed" : "Incomplete"

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "showTaskDetail", sender: indexPath)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showTaskDetail",
           let indexPath = sender as? IndexPath,
           let detailVC = segue.destination as? TaskDetailViewController {

            detailVC.task = tasks[indexPath.row]

            detailVC.onTaskUpdated = { updatedTask in
                self.tasks[indexPath.row] = updatedTask
                self.tableView.reloadData()
            }
        }
    }
}
