<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tutorials.aspx.cs" Inherits="Web_Assignment.Tutorials" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>All Tutorials — PyLearn</title>
    <link href="style.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&family=JetBrains+Mono&display=swap" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <nav class="navbar">
            <div class="navbar-inner">
                <a href="Default.aspx" class="navbar-brand">🐍 PyLearn</a>
                <div class="navbar-links">
                    <a href="Default.aspx" class="nav-link">Home</a>
                    <a href="Tutorials.aspx" class="nav-link">Tutorials</a>
                    <a href="about.html" class="nav-link">About</a>
                    <a href="Login.aspx" class="nav-link">Login</a>
                    <a href="Register.aspx" class="nav-link primary">Sign Up 🚀</a>
                </div>
            </div>
        </nav>

        <section style="background: linear-gradient(180deg, #FFEECC 0%, #FFF9F0 100%); padding: 60px 24px; border-bottom: 3px solid #2D3436; position: relative; overflow: hidden;">
            <div class="floating-shapes">
                <div class="shape shape-1"><svg viewBox="0 0 60 60"><circle cx="30" cy="30" r="26" fill="#FF6B6B" stroke="#2D3436" stroke-width="3"/></svg></div>
                <div class="shape shape-2"><svg viewBox="0 0 50 50"><polygon points="25,4 46,46 4,46" fill="#4ECDC4" stroke="#2D3436" stroke-width="3"/></svg></div>
                <div class="shape shape-3"><svg viewBox="0 0 55 55"><rect x="6" y="6" width="43" height="43" rx="8" fill="#9B59FF" stroke="#2D3436" stroke-width="3" transform="rotate(15 27 27)"/></svg></div>
            </div>
            <div style="max-width: 900px; margin: 0 auto; text-align: center; position: relative; z-index: 2;">
                <div class="breadcrumb" style="text-align: center;">
                    <a href="Default.aspx">Home</a> / Tutorials
                </div>
                <h1 style="font-size: 56px; font-weight: 900; color: #2D3436; margin-bottom: 12px; letter-spacing: -1px;">All <span class="highlight-yellow">Tutorials</span></h1>
                <p style="color: #6C7378; font-size: 18px;">6 modules · Beginner to Advanced · Free forever</p>
            </div>
        </section>

        <section>
            <div class="card-grid">

                <a href="Tutorial.aspx?id=1" class="card card-1">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <path d="M 22 6 Q 30 18 30 30 L 14 30 Q 14 18 22 6 Z" fill="#FF6B6B" stroke="#2D3436" stroke-width="2"/>
                            <circle cx="22" cy="18" r="3.5" fill="#FFF" stroke="#2D3436" stroke-width="1.5"/>
                            <path d="M 14 30 L 10 40 L 18 35 Z" fill="#FFD43B" stroke="#2D3436" stroke-width="2"/>
                            <path d="M 30 30 L 34 40 L 26 35 Z" fill="#FFD43B" stroke="#2D3436" stroke-width="2"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 1</span>
                    <div class="card-title">Setup &amp; Basics</div>
                    <p>Install Python, understand pip, set up all the libraries you'll need. Zero experience required.</p>
                    <div class="card-meta">
                        <span class="tag tag-beginner">Beginner</span>
                        <span class="duration">⏱ 15 min</span>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=2" class="card card-2">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <rect x="6" y="9" width="32" height="26" rx="3" fill="#4ECDC4" stroke="#2D3436" stroke-width="2"/>
                            <rect x="10" y="13" width="7" height="8" fill="#FF6B6B"/>
                            <rect x="18" y="13" width="7" height="8" fill="#FFD43B"/>
                            <rect x="26" y="13" width="7" height="8" fill="#9B59FF"/>
                            <rect x="10" y="22" width="7" height="8" fill="#45B7FF"/>
                            <rect x="18" y="22" width="7" height="8" fill="#FF9F1C"/>
                            <rect x="26" y="22" width="7" height="8" fill="#FF80AB"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 2</span>
                    <div class="card-title">Pillow Basics</div>
                    <p>Open images, inspect pixels, understand color modes, and display images with Pillow.</p>
                    <div class="card-meta">
                        <span class="tag tag-beginner">Beginner</span>
                        <span class="duration">⏱ 25 min</span>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=3" class="card card-3">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <rect x="4" y="14" width="36" height="24" rx="3" fill="#45B7FF" stroke="#2D3436" stroke-width="2"/>
                            <circle cx="22" cy="26" r="8" fill="#2D3436"/>
                            <circle cx="22" cy="26" r="5" fill="#666"/>
                            <circle cx="20" cy="24" r="1.5" fill="#FFF"/>
                            <rect x="17" y="8" width="10" height="6" rx="1" fill="#45B7FF" stroke="#2D3436" stroke-width="2"/>
                            <circle cx="34" cy="19" r="1.5" fill="#FFD43B" stroke="#2D3436" stroke-width="1.2"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 3</span>
                    <div class="card-title">OpenCV Camera</div>
                    <p>Open your webcam, capture photos with a keypress, and record video files using OpenCV.</p>
                    <div class="card-meta">
                        <span class="tag tag-intermediate">Intermediate</span>
                        <span class="duration">⏱ 30 min</span>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=4" class="card card-4">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <rect x="17" y="6" width="10" height="20" rx="5" fill="#FF6B6B" stroke="#2D3436" stroke-width="2"/>
                            <path d="M 11 26 Q 11 34 22 34 Q 33 34 33 26" fill="none" stroke="#2D3436" stroke-width="2"/>
                            <line x1="22" y1="34" x2="22" y2="40" stroke="#2D3436" stroke-width="2"/>
                            <line x1="16" y1="40" x2="28" y2="40" stroke="#2D3436" stroke-width="2"/>
                            <path d="M 6 16 Q 2 22 6 28" fill="none" stroke="#FFD43B" stroke-width="2" stroke-linecap="round"/>
                            <path d="M 38 16 Q 42 22 38 28" fill="none" stroke="#FFD43B" stroke-width="2" stroke-linecap="round"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 4</span>
                    <div class="card-title">Audio Recording</div>
                    <p>Record microphone audio, understand sample rate and channels, save as WAV files.</p>
                    <div class="card-meta">
                        <span class="tag tag-intermediate">Intermediate</span>
                        <span class="duration">⏱ 25 min</span>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=5" class="card card-5">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <rect x="5" y="7" width="34" height="24" rx="2" fill="#FFF" stroke="#2D3436" stroke-width="2"/>
                            <line x1="9" y1="12" x2="22" y2="12" stroke="#FF6B6B" stroke-width="2" stroke-linecap="round"/>
                            <line x1="9" y1="17" x2="30" y2="17" stroke="#4ECDC4" stroke-width="2" stroke-linecap="round"/>
                            <line x1="9" y1="22" x2="19" y2="22" stroke="#45B7FF" stroke-width="2" stroke-linecap="round"/>
                            <line x1="9" y1="27" x2="25" y2="27" stroke="#FFD43B" stroke-width="2" stroke-linecap="round"/>
                            <path d="M 17 31 L 17 36 L 27 36 L 27 31" fill="#9B59FF" stroke="#2D3436" stroke-width="2"/>
                            <line x1="12" y1="40" x2="32" y2="40" stroke="#2D3436" stroke-width="2" stroke-linecap="round"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 5</span>
                    <div class="card-title">Screen Recording</div>
                    <p>Capture your entire screen with cursor tracking using PyScreenRecorder.</p>
                    <div class="card-meta">
                        <span class="tag tag-intermediate">Intermediate</span>
                        <span class="duration">⏱ 20 min</span>
                    </div>
                </a>

                <a href="Tutorial.aspx?id=6" class="card card-6">
                    <div class="card-icon-wrap">
                        <svg viewBox="0 0 44 44">
                            <path d="M 8 20 Q 8 13 14 13 L 30 13 Q 36 13 36 20 L 36 28 Q 36 34 30 34 L 26 34 L 22 28 L 18 34 L 14 34 Q 8 34 8 28 Z" fill="#FF9F1C" stroke="#2D3436" stroke-width="2"/>
                            <rect x="12" y="22" width="7" height="2" fill="#2D3436" rx="1"/>
                            <rect x="14.5" y="19.5" width="2" height="7" fill="#2D3436" rx="1"/>
                            <circle cx="27" cy="20" r="1.5" fill="#FF6B6B" stroke="#2D3436" stroke-width="1"/>
                            <circle cx="30" cy="23" r="1.5" fill="#FFD43B" stroke="#2D3436" stroke-width="1"/>
                            <circle cx="24" cy="23" r="1.5" fill="#4ECDC4" stroke="#2D3436" stroke-width="1"/>
                            <circle cx="27" cy="26" r="1.5" fill="#9B59FF" stroke="#2D3436" stroke-width="1"/>
                        </svg>
                    </div>
                    <span class="card-module-num">Module 6</span>
                    <div class="card-title">Sprite Animation</div>
                    <p>Build sprite-sheet animation with the Arcade library — foundation for 2D games.</p>
                    <div class="card-meta">
                        <span class="tag tag-advanced">Advanced</span>
                        <span class="duration">⏱ 40 min</span>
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
