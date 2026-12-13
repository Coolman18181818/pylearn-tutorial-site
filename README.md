# PyLearn — Python Image & Special Effects Tutorials

A tutorial website that teaches beginners Python for image processing and special effects (Pillow, OpenCV, PyAudio and Arcade). Built with **ASP.NET Web Forms** on .NET Framework 4.7.2.

Assignment for the **Web Applications (WAP)** module, Asia Pacific University.

![Home page](docs/screenshot-home.png)

## Pages

- **Home** (`Default.aspx`) — hero section, learning-progress card (score, modules, quizzes, streak) and curriculum overview
- **All Tutorials** (`Tutorials.aspx`) — the list of modules
- **Tutorial** (`Tutorial.aspx`) — step-by-step lessons (installing Python, using pip, and onward)
- **Register** (`register.aspx`) — sign-up form with ASP.NET validators; passwords stored as SHA-256 hashes
- **Login** (`Login.aspx`) — sign in with a registered account, plus a forgot-password hint
- **About** (`about.html`) — about the website

![Tutorials page](docs/screenshot-tutorials.png)

## Tech

ASP.NET Web Forms · C# · .NET Framework 4.7.2 · HTML / CSS / JavaScript

## Run it

1. Open `Web Assignment.sln` in **Visual Studio 2022** (with the *ASP.NET and web development* workload).
2. Visual Studio restores the NuGet packages automatically on first build.
3. Press **F5** — the site opens in your browser through IIS Express.

No database setup is needed: the first time you register, the site creates a `PyLearnSite` database in SQL Server LocalDB (installed with Visual Studio).

## My contributions

I built most of the site (7 of its 8 commits): the page layouts, the home page design and stylesheet (`StyleSheet.css`), and the tutorial and registration pages.

## Team

- Me — [@Coolman18181818](https://github.com/Coolman18181818)
- Enoch
