<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Web_Assignment.Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>PyLearn — Master Python Image &amp; Special Effects</title>

    <!-- Links --> 
    <link href="StyleSheet.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=JetBrains+Mono&display=swap" rel="stylesheet" />
</head>
<body>

    <!-- Navigator --> 
    <nav class="nav">
        <div class="nav-inner"> 
            <a href="#" class="brand">
                <span class="brand-mark">P</span>
                PyLearn
            </a>
            <div class="nav-links">
                <a href="#curriculum" class="nav-link">Curriculum</a>
                <a href="#" class="nav-link">FAQ</a>
                <a href="Register.aspx" class="nav-link">Register</a>
                <a href="Login.aspx" class="nav-link">Log-in</a>
            </div>
        </div>
    </nav> 

    <!-- Hero Section -->
    <section class="hero">
        
        <div class="side-top">
            Python . Image &amp; Special Effects
        </div>

        <div class="title">
            Learn Python by making <span class="highlight">beautiful</span> things.
        </div>

        <div class="description">
            An editorial guide to Pillow, OpenCV, PyAudio and Arcade — designed for beginners who want to see their code come to life.
        </div>

        <!-- Buttons --> 
        <div class="hero-buttons">
            <a href="#curriculum" class="btn-start-learning">
                Start Learning →
            </a>
            <a href="#" class="btn-see-progress">
                See Progress
            </a>
        </div>
    </section>

    <section>
        <!-- ====== PROGRESSSSSSSSSSSS CARDDDDDDDDD =============== 
            Category class:
            1. Layout
            class="progress-wrap"
            class="progress-card"
            class="progress-grid"
            class="progress-item"
            class="progress-of stay remain" 



            
            
            
            -->
         <div class="progress-wrap">
        <div class="progress-card">
            <div class="progress-card-head">
                <h3>🏆 Your Learning Progress</h3>
                <p>Track your journey through the curriculum</p>
            </div>

            <div class="progress-grid">
                <div class="progress-item">
                    <div class="progress-icon icon-yellow">⭐</div>
                    <div>
                        <div class="progress-num">0 <span class="progress-of">/ 600</span></div>    <!-- <span>" wrap text in a line, separate for design-->
                        <div class="progress-label">Overall Score</div>
                    </div>
                </div>

                <div class="progress-item">
                    <div class="progress-icon icon-mint">✓</div>
                    <div>
                        <div class="progress-num">0 <span class="progress-of">/ 6</span></div>
                        <div class="progress-label">Modules Done</div>
                    </div>
                </div>

                <div class="progress-item">
                    <div class="progress-icon icon-coral">🏆</div>
                    <div>
                        <div class="progress-num">0 <span class="progress-of">/ 6</span></div>
                        <div class="progress-label">Quizzes Passed</div>
                    </div>
                </div>

                <div class="progress-item">
                    <div class="progress-icon icon-purple">🔥</div>
                    <div>
                        <div class="progress-num">0 <span class="progress-of">days</span></div>
                        <div class="progress-label">Learning Streak</div>
                    </div>
                </div>

            </div>
        </div>
    </div>


          <!-- ================== MODULE CARDS ===== -->
    <section class="modules-section" id="curriculum">

        <div class="section-eyebrow">Curriculum</div>
        <h2 class="section-title">Six modules, one journey</h2>
        <p class="section-subtitle">From your first image to a full sprite animation. Click any module to start.</p>

        <div class="modules-grid">

            <a href="Tutorial.aspx?id=1" class="module-card">
                <span class="module-num">01</span>
                <div class="module-icon">🐍</div>
                <h3>Setup &amp; Basics</h3>
                <p>Install Python and every library you need. Zero experience required.</p>
                <div class="module-meta">
                    <span class="pill pill-beginner">Beginner</span>
                    <span class="module-time">⏱ 15 min</span>
                </div>
            </a>

            <a href="Tutorial.aspx?id=2" class="module-card">
                <span class="module-num">02</span>
                <div class="module-icon">🖼️</div>
                <h3>Pillow Image Basics</h3>
                <p>Open, inspect and manipulate images pixel by pixel with Pillow.</p>
                <div class="module-meta">
                    <span class="pill pill-beginner">Beginner</span>
                    <span class="module-time">⏱ 25 min</span>
                </div>
            </a>

            <a href="Tutorial.aspx?id=3" class="module-card">
                <span class="module-num">03</span>
                <div class="module-icon">📷</div>
                <h3>OpenCV Camera</h3>
                <p>Open your webcam, take snapshots and record video with OpenCV.</p>
                <div class="module-meta">
                    <span class="pill pill-intermediate">Intermediate</span>
                    <span class="module-time">⏱ 30 min</span>
                </div>
            </a>

            <a href="Tutorial.aspx?id=4" class="module-card">
                <span class="module-num">04</span>
                <div class="module-icon">🎤</div>
                <h3>Audio Recording</h3>
                <p>Record from your mic, understand sample rates, save as WAV files.</p>
                <div class="module-meta">
                    <span class="pill pill-intermediate">Intermediate</span>
                    <span class="module-time">⏱ 25 min</span>
                </div>
            </a>

            <a href="Tutorial.aspx?id=5" class="module-card">
                <span class="module-num">05</span>
                <div class="module-icon">🖥️</div>
                <h3>Screen Recording</h3>
                <p>Capture your screen with cursor tracking using PyScreenRecorder.</p>
                <div class="module-meta">
                    <span class="pill pill-intermediate">Intermediate</span>
                    <span class="module-time">⏱ 20 min</span>
                </div>
            </a>

            <a href="Tutorial.aspx?id=6" class="module-card">
                <span class="module-num">06</span>
                <div class="module-icon">🎮</div>
                <h3>Sprite Animation</h3>
                <p>Build 2D sprite animations with Arcade — game dev basics.</p>
                <div class="module-meta">
                    <span class="pill pill-advanced">Advanced</span>
                    <span class="module-time">⏱ 40 min</span>
                </div>
            </a>

        </div>
    </section>


    <!-- ===== FOOTER ===== -->
    <footer class="footer">
        <div class="footer-inner">
            <div class="footer-brand">
                <a href="#" class="brand">
                    <span class="brand-mark">P</span>
                    PyLearn
                </a>
                <p>An editorial guide to Python Image &amp; Special Effects — for total beginners.</p>
            </div>
            <div class="footer-col">
                <h5>Learn</h5>
                <ul>
                    <li><a href="#curriculum">Curriculum</a></li>
                    <li><a href="#">FAQ</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h5>Account</h5>
                <ul>
                    <li><a href="Login.aspx">Sign in</a></li>
                    <li><a href="Register.aspx">Sign up</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <span>© 2026 PyLearn · CT050-3-2-WAPP · Asia Pacific University</span>
        </div>
    </footer>




    </section>

</body>
</html>