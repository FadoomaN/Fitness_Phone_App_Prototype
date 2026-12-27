<h1 align="center">💪 Fitness App — A New Journey</h1>

<p align="center"><strong>Making fitness easier to understand, easier to follow and easier to stick with.</strong></p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white">
  <img alt="Mobile app" src="https://img.shields.io/badge/Project-Mobile_App-E67E22?style=for-the-badge">
  <img alt="Early development" src="https://img.shields.io/badge/Status-Just_Getting_Started-7C3AED?style=for-the-badge">
</p>

---

## 👋 Why I'm building this

I love technology, and I also love training. So naturally, I started wondering how I could bring those two interests together to create something genuinely useful.

Getting into fitness can be overwhelming. It is not always about a lack of motivation — sometimes people simply do not know what to do, how to perform an exercise correctly or how to build a routine that works for them.

I want to explore how technology can make that journey a little easier.

The vision is to create an accessible fitness companion that combines clear exercise guidance, nutrition planning and personal progress without making the experience unnecessarily complicated.

This is a brand-new project. I'm excited about the idea, and there is a lot to learn and build before it becomes a real product.

## 🎨 From ideas to a prototype

<table>
  <tr>
    <td align="center" width="50%"><img src="flutter_application_1/lib/assets/conceptual_frames/main_frame_concept_no1.png" alt="Early interface concept one" width="100%"><br><strong>Concept 01</strong></td>
    <td align="center" width="50%"><img src="flutter_application_1/lib/assets/conceptual_frames/main_frame_concept_no2.png" alt="Early interface concept two" width="100%"><br><strong>Concept 02</strong></td>
  </tr>
</table>

These are early design concepts stored in the repository, not screenshots of implemented application features. The design is expected to evolve.

## 🎯 The vision

| Area | Planned direction |
| --- | --- |
| 🏋️ Training | Structured workouts and approachable exercise guidance |
| 🎥 Technique | Clear visual instructions that help users understand how to perform exercises |
| 🥗 Nutrition | Practical meal planning and nutritional guidance |
| 📈 Progress | A clear overview of personal development over time |
| 📷 Gallery | Optional progress photos with privacy in mind |
| 🧠 Consistency | Explore ways to encourage healthy, sustainable habits |

These are product goals, not features available in the current prototype.

## 🚧 Where we are right now

We have only recently started development. The public repository currently contains an initial Flutter scaffold, a minimal application entry point and early UI concepts.

The immediate focus is on learning Flutter, exploring the interface and establishing a solid foundation before adding complex features.

## 🛠️ Technology

**Current:** Dart, Flutter and the Material UI package.

Additional backend and personalization technologies may be evaluated as the project develops. They are not integrated into the checked-in application yet.

## 🗺️ Early roadmap

- [x] Establish the initial Flutter project.
- [x] Create and explore initial interface concepts.
- [ ] Build the core navigation and reusable UI components.
- [ ] Prototype the training experience and exercise instructions.
- [ ] Explore nutrition and progress-tracking workflows.
- [ ] Evaluate backend, data privacy and accessibility requirements.
- [ ] Test and refine the experience before an eventual MVP.

No release date is promised at this stage.

## ⚙️ Run the current scaffold

Use a Flutter SDK with a Dart version compatible with the project's `pubspec.yaml`.

```bash
git clone https://github.com/FadoomaN/Fitness_Phone_App_Prototype.git
cd Fitness_Phone_App_Prototype/flutter_application_1
flutter pub get
```

For the exercise API, create a local config file and add your WorkoutX key as `WORKOUTX_KEY`:

```powershell
Copy-Item api_config.example.json api_config.json
# Edit api_config.json and enter your key.
cd ..
.\run.bat
```

Keep `api_config.json` local; Git ignores it. The script supplies the API config to Flutter, so the key does not need to be typed into the command. Build an Android APK with `.\build.bat apk --release`.

API keys embedded in a Flutter client can be extracted from the built app. This local config keeps the key out of source control, but a production app should call the provider through a backend that holds the key. Do not use this client-side key setup for a public release.

The current public version is a minimal scaffold rather than a usable fitness application. The build has not been independently verified.

## 💡 What this project means to me

This is more than an opportunity to learn a new programming language or framework. It is a chance to explore whether something I build can eventually help people in their everyday lives.

I'm looking forward to sharing the development process, including the experiments, lessons and changes along the way.

Every big project starts somewhere. This is where ours begins. 🚀

---

<p align="center">
  <a href="https://github.com/FadoomaN">Fadi Al Hazim</a> · <a href="https://fadialhazim.com">Follow my engineering journey</a><br>
  <em>Stay curious. Keep building. Never stop learning.</em>
</p>
