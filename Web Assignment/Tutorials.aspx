<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tutorials.aspx.cs" Inherits="Web_Assignment.Tutorials" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>All Tutorials — PyLearn</title>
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

        <!-- Header -->
        <div class="tutorial-header">
            <div class="tutorial-header-inner">
                <div class="breadcrumb">
                    <a href="Default.aspx">Home</a> / Tutorials
                </div>
                <h1 class="tutorial-title">All Tutorials</h1>
                <p style="color: #6c757d; font-size: 16px;">6 modules · Beginner to Advanced · Free forever</p>
            </div>
        </div>

        <!-- Module cards -->
        <section>
            <div class="card-grid">

                <a href="Tutorial.aspx?id=1" class="card">
                    <div class="card-header">
                        <div class="card-icon">🐍</div>
                        <div class="card-title">Setup &amp; Basics</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 1</strong><br/>Install Python, understand pip, and set up all the libraries you'll need for this journey.</p>
                        <div class="card-meta">
                            <span class="tag tag-beginner">Beginner</span>
                            <span class="duration">⏱ 15 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=2" class="card">
                    <div class="card-header">
                        <div class="card-icon">🖼️</div>
                        <div class="card-title">Pillow Image Basics</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 2</strong><br/>Open images, read pixel values, understand color modes, and display images with Pillow (PIL).</p>
                        <div class="card-meta">
                            <span class="tag tag-beginner">Beginner</span>
                            <span class="duration">⏱ 25 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=3" class="card">
                    <div class="card-header">
                        <div class="card-icon">📷</div>
                        <div class="card-title">OpenCV Camera</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 3</strong><br/>Open your webcam, capture photos with a keypress, and record video files using OpenCV.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 30 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=4" class="card">
                    <div class="card-header">
                        <div class="card-icon">🎤</div>
                        <div class="card-title">Audio Recording</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 4</strong><br/>Record microphone audio, understand sample rate and channels, save as WAV files.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 25 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=5" class="card">
                    <div class="card-header">
                        <div class="card-icon">🖥️</div>
                        <div class="card-title">Screen Recording</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 5</strong><br/>Capture your entire screen with cursor tracking using PyScreenRecorder.</p>
                        <div class="card-meta">
                            <span class="tag tag-intermediate">Intermediate</span>
                            <span class="duration">⏱ 20 min</span>
                        </div>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=6" class="card">
                    <div class="card-header">
                        <div class="card-icon">🎮</div>
                        <div class="card-title">Sprite Animation</div>
                    </div>
                    <div class="card-body">
                        <p><strong>Module 6</strong><br/>Build sprite-sheet animation with the Arcade library — the foundation for 2D games.</p>
                        <div class="card-meta">
                            <span class="tag tag-advanced">Advanced</span>
                            <span class="duration">⏱ 40 min</span>
                        </div>
                    </div>
                </a>

            </div>
        </section>

        <footer>
            <p><strong>PyLearn</strong> © 2026 — Learn Python Image &amp; Special Effects</p>
            <p>Built for CT050-3-2-WAPP · Asia Pacific University</p>
        </footer>

    </form>
</body>
</html>
