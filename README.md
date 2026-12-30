# 📸 Photo Scavenger Hunt
 
**An iOS app where you complete challenges by taking on a list of tasks and proving each one with a photo.**
 
Pick a task, attach a photo, and watch it get checked off and pinned to a map with your picture as the marker.
 
<p align="center">
  <img src="https://github.com/YourAznGurl/photo-scavenger-hunt/blob/main/Simulator%20Screen%20Recording%20-%20iPhone%2017%20Pro%20-%202026-09-07%20at%2021.21.06.gif" alt="Photo Scavenger Hunt demo: selecting a task, adding a photo, and viewing it on the map" width="300">
</p>
 
## ✨ Features
 
- **Task list:** browse a set of scavenger hunt challenges
- **Task details:** tap a task to see more about it
- **Photo completion:** attaching a photo marks the task complete
- **Live status updates:** the main list refreshes when you return to it
- **Photo map pins:** custom map annotations show a thumbnail of your photo
- **Full-screen viewer:** tap a pin to see the full image
 
## 🛠️ Tech Stack
 
| Area | Technology |
|---|---|
| Language | Swift |
| UI | UIKit |
| Photo selection | PhotosUI (`PHPickerViewController`) |
| Maps | MapKit, custom annotation views |
| IDE | Xcode |
 
## 🧩 Challenges Solved
 
- **Asynchronous image loading:** handled photos returned by `PHPickerViewController` and updated the UI once they loaded.
- **Map refresh:** kept the map annotation in sync after a new photo was selected.
- **Passing data back:** used a callback so the task list reflects changes made on the detail screen.
- **Missing location data:** simulator photos have no GPS metadata, so the app assigns them sample locations around Florida.
 
## 🚀 Getting Started
 
**Requirements:** a Mac with Xcode installed.
 
1. Clone the repository:
   ```bash
   git clone https://github.com/YourAznGurl/photo-scavenger-hunt.git
   ```
2. Open the `.xcodeproj` file in Xcode.
3. Choose an iPhone simulator.
4. Press **⌘R** to build and run.
 
## 👩‍💻 Author
 
**Ena Tarumi**
Computer Science student at Florida Atlantic University
 
[LinkedIn](https://www.linkedin.com/in/yourazngurl/) · [GitHub](https://github.com/YourAznGurl)
 
## 📄 License
 
Copyright 2026 Ena Tarumi. Licensed under the [Apache License 2.0](LICENSE).
 
---
 
*Created as part of the CodePath iOS Development course.*
 
