<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Web_Assignment.Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>PyLearn — Master Python Image &amp; Special Effects</title>
    <link href="style.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono&display=swap" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <!-- Navbar -->
        <nav class="navbar">
            <div class="navbar-inner">
                <a href="Default.aspx" class="navbar-brand">🐍 PyLearn</a>
                <div class="navbar-links">
                    <a href="Default.aspx" class="nav-link">Home</a>
                    <a href="Tutorials.aspx" class="nav-link">Tutorials</a>
                    <a href="about.html" class="nav-link">About</a>
                    <a href="Login.aspx" class="nav-link">Login</a>
                    <a href="Register.aspx" class="nav-link primary">Sign Up</a>
                </div>
            </div>
        </nav>

        <!-- Hero -->
        <section class="hero">
            <span class="hero-badge">🎨 Image &amp; Special Effects</span>
            <h1>Master Python for Images,<br/>Audio &amp; Animation</h1>
            <p>Learn to manipulate images with Pillow, capture from your webcam with OpenCV, record audio with PyAudio, and build sprite animations with Arcade — all with hands-on tutorials designed for beginners.</p>
            <a href="Tutorials.aspx" class="btn btn-yellow">Start Learning Free →</a>
        </section>

        <!-- Features -->
        <section>
            <h2 class="section-title">Why Learn With PyLearn?</h2>
            <p class="section-subtitle">Everything you need to go from zero to building real Python visual projects</p>

            <div class="feature-grid">
                <div class="feature">
                    <div class="feature-icon">📚</div>
                    <h3>Step-by-Step Lessons</h3>
                    <p>Structured curriculum from installation basics to advanced animations.</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">💻</div>
                    <h3>Real Code Examples</h3>
                    <p>Every concept comes with working Python code you can copy, run, and modify.</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">🎯</div>
                    <h3>Test Your Knowledge</h3>
                    <p>Coding quizzes after each module to reinforce what you've learned.</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">🎨</div>
                    <h3>Visual Learning</h3>
                    <p>See the effects of your code with images, videos, and live animations.</p>
                </div>
            </div>
        </section>

        <!-- Modules -->
        <section style="background: white;">
            <h2 class="section-title">6 Modules, One Journey</h2>
            <p class="section-subtitle">From opening your first image to building an animated sprite game</p>

            <div class="card-grid">
                <a href="Tutorial.aspx?id=1" class="card">
                    <div class="card-header">
                        <div class="card-icon">🐍</div>
                        <div class="card-title">Module 1<br/>Setup &amp; Basics</div>
                    </div>
                    <div class="card-body">
                        <p>Install Python, pip, and Visual Studio Code. Understand what libraries are and how to install them.</p>
                        <div class="card-meta">
                            <span class="tag tag-beginner">Beginner</span>
                            <span class="duration">⏱ 15 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=2" class="card">
                    <div class="card-header">
                        <div class="card-icon">🖼️</div>
                        <div class="card-title">Module 2<br/>Pillow Image Basics</div>
                    </div>
                    <div class="card-body">
                        <p>Open images, inspect pixels, understand color modes, and display images with the Pillow library.</p>
                        <div class="card-meta">
                            <span class="tag tag-beginner">Beginner</span>
                            <span class="duration">⏱ 25 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=3" class="card">
                    <div class="card-header">
                        <div class="card-icon">📷</div>
                        <div class="card-title">Module 3<br/>OpenCV Camera</div>
                    </div>
                    <div class="card-body">
                        <p>Access your webcam, capture photos with a keypress, and record video files using OpenCV.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 30 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=4" class="card">
                    <div class="card-header">
                        <div class="card-icon">🎤</div>
                        <div class="card-title">Module 4<br/>Audio Recording</div>
                    </div>
                    <div class="card-body">
                        <p>Record microphone audio in real time, understand sample rates and channels, save as WAV files.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 25 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=5" class="card">
                    <div class="card-header">
                        <div class="card-icon">🖥️</div>
                        <div class="card-title">Module 5<br/>Screen Recording</div>
                    </div>
                    <div class="card-body">
                        <p>Capture your entire screen with mouse tracking using PyScreenRecorder — great for tutorials.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 20 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=6" class="card">
                    <div class="card-header">
                        <div class="card-icon">🎮</div>
                        <div class="card-title">Module 6<br/>Sprite Animation</div>
                    </div>
                    <div class="card-body">
                        <p>Build a sprite-sheet animation with the Arcade library — the foundation of 2D games.</p>
                        <div class="card-meta">
                            <span class="tag tag-advanced">Advanced</span>
                            <span class="duration">⏱ 40 min</span>
                        </div>
                    </div>
                </a>
            </div>
        </section>

        <!-- CTA -->
        <section style="text-align: center; padding: 80px 24px; background: #f0f7ff;">
            <h2 class="section-title">Ready to Start?</h2>
            <p class="section-subtitle">Create a free account to track your progress and take the coding quizzes.</p>
            <a href="Register.aspx" class="btn">Create Free Account</a>
            <a href="Tutorials.aspx" class="btn btn-secondary" style="margin-left: 12px;">Browse Tutorials</a>
        </section>

        <footer>
            <p><strong>PyLearn</strong> © 2026 — Learn Python Image &amp; Special Effects</p>
            <p>Built for CT050-3-2-WAPP · Asia Pacific University</p>
        </footer>

    </form>
</body>
</html>
