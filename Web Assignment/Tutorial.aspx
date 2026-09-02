<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tutorial.aspx.cs" Inherits="Web_Assignment.Tutorial" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Tutorial — PyLearn</title>
    <link href="style.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/themes/prism-tomorrow.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/plugins/toolbar/prism-toolbar.min.css" rel="stylesheet" />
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

        <!-- Tutorial header -->
        <div class="tutorial-header">
            <div class="tutorial-header-inner">
                <div class="breadcrumb">
                    <a href="Default.aspx">Home</a> / <a href="Tutorials.aspx">Tutorials</a> / <span runat="server" id="lblCrumb">Tutorial</span>
                </div>
                <h1 class="tutorial-title" runat="server" id="lblTitle">Tutorial</h1>
                <div class="tutorial-meta">
                    <span runat="server" id="lblDifficulty" class="tag">Beginner</span>
                    <span class="duration" runat="server" id="lblDuration">⏱ 15 min</span>
                </div>
            </div>
        </div>

        <!-- ============ TUTORIAL 1: SETUP ============ -->
        <div id="tut1" runat="server" visible="false" class="tutorial-content">
            <p>Welcome to PyLearn! Before we start playing with images, audio, and animations, we need to set up your Python environment. This tutorial takes you from an empty computer to a fully working Python setup ready for image and special effects work.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Install Python, understand pip, install Visual Studio Code, and install all the libraries used across this course: Pillow, OpenCV, PyAudio, PyScreenRecorder, and Arcade.
            </div>

            <h2>Step 1 — Install Python</h2>
            <p>Python is the programming language we'll use for everything. Download it from the official website:</p>
            <ul>
                <li>Go to <code>python.org/downloads</code></li>
                <li>Download the latest Python 3.x version for Windows</li>
                <li><strong>Important:</strong> during installation, tick "Add Python to PATH" before clicking Install</li>
            </ul>

            <p>Verify the installation by opening Command Prompt and typing:</p>
            <pre><code class="language-bash">python --version</code></pre>
            <p>You should see something like <code>Python 3.12.1</code>.</p>

            <h2>Step 2 — What is pip?</h2>
            <p><strong>pip</strong> is Python's package installer. It downloads and installs libraries (bundles of pre-written code) from the internet. Every library in this course is installed with pip.</p>

            <p>Check pip works:</p>
            <pre><code class="language-bash">pip --version</code></pre>

            <h2>Step 3 — Install Visual Studio Code</h2>
            <p>VS Code is a free, lightweight code editor perfect for Python. Download it from <code>code.visualstudio.com</code>. After installing, open it and install the <strong>Python extension</strong> from the Extensions marketplace (Ctrl+Shift+X, search "Python").</p>

            <h2>Step 4 — Install All Libraries at Once</h2>
            <p>Open Command Prompt and run this single command to install every library we'll use in this course:</p>
            <pre><code class="language-bash">pip install Pillow opencv-python pyaudio pyscreenrecorder arcade</code></pre>

            <div class="info-box warning">
                <strong>⚠️ PyAudio installation issue on Windows?</strong>
                If PyAudio fails to install, run this instead: <code>pip install pipwin</code> then <code>pipwin install pyaudio</code>
            </div>

            <h2>Step 5 — Verify Everything Works</h2>
            <p>Create a file called <code>test.py</code> and paste this code:</p>
            <pre><code class="language-python">from PIL import Image
import cv2
import pyaudio
import arcade

print("All libraries loaded successfully!")
print(f"Pillow version: {Image.__version__}")
print(f"OpenCV version: {cv2.__version__}")
print(f"Arcade version: {arcade.VERSION}")</code></pre>

            <p>Run it with:</p>
            <pre><code class="language-bash">python test.py</code></pre>

            <div class="info-box success">
                <strong>✅ Setup Complete!</strong>
                If you see version numbers printed without errors, you're ready to move on to Module 2.
            </div>
        </div>

        <!-- ============ TUTORIAL 2: PILLOW ============ -->
        <div id="tut2" runat="server" visible="false" class="tutorial-content">
            <p><strong>Pillow</strong> is the most popular Python library for opening, inspecting, and manipulating image files. It's a friendly fork of the older PIL (Python Imaging Library) and supports over 30 file formats including JPEG, PNG, GIF, and TIFF.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Open an image file, read its properties (size, color mode), inspect individual pixel values, and display it on screen.
            </div>

            <h2>Step 1 — Import Pillow</h2>
            <p>Pillow is imported using the name <code>PIL</code> (its old name). We only need the <code>Image</code> module for now:</p>
            <pre><code class="language-python">from PIL import Image</code></pre>

            <h2>Step 2 — Open an Image</h2>
            <p>Use <code>Image.open()</code> and pass the file path. The <code>r</code> before the string tells Python to treat backslashes as literal characters (important for Windows paths):</p>
            <pre><code class="language-python">img = Image.open(r"D:\path\to\your\image.png")</code></pre>

            <h2>Step 3 — Check Image Properties</h2>
            <p>Once opened, the image object gives you lots of information:</p>
            <pre><code class="language-python">print(f"Resolution: {img.width} x {img.height} pixels")
print(f"Total pixels: {img.width * img.height}")
print(f"Color mode: {img.mode}")
print(f"Number of color channels: {len(img.getbands())}")</code></pre>

            <h2>Step 4 — Understanding Color Modes</h2>
            <p>The <code>img.mode</code> tells you how each pixel's color is stored. Here are the most common modes:</p>
            <table>
                <tr>
                    <th>Mode</th>
                    <th>Meaning</th>
                    <th>Channels</th>
                </tr>
                <tr><td><code>1</code></td><td>Black and White (1-bit)</td><td>1</td></tr>
                <tr><td><code>L</code></td><td>Grayscale (8-bit)</td><td>1</td></tr>
                <tr><td><code>P</code></td><td>Palette-based</td><td>1</td></tr>
                <tr><td><code>RGB</code></td><td>Color (Red, Green, Blue)</td><td>3</td></tr>
                <tr><td><code>RGBA</code></td><td>Color + Alpha (transparency)</td><td>4</td></tr>
                <tr><td><code>CMYK</code></td><td>Print colors (Cyan, Magenta, Yellow, Black)</td><td>4</td></tr>
            </table>

            <h2>Step 5 — Read a Pixel Value</h2>
            <p>Use <code>getpixel((x, y))</code> to read the color at a specific position:</p>
            <pre><code class="language-python">pixel = img.getpixel((100, 50))
print(pixel)  # e.g. (255, 128, 0) for RGB — red-orange</code></pre>

            <p>For RGB images, each pixel is a tuple of 3 numbers (0-255) representing red, green, and blue.</p>

            <h2>Step 6 — Loop Through Pixels</h2>
            <p>Read a small block of pixels in the center of the image:</p>
            <pre><code class="language-python">startRow = int(img.height / 2)
startCol = int(img.width / 2)

for y in range(startRow, startRow + 3):
    for x in range(startCol, startCol + 3):
        pixel = img.getpixel((x, y))
        print(f"{pixel} ", end="")
    print()</code></pre>

            <h2>Step 7 — Display the Image</h2>
            <p>The simplest way to show an image is:</p>
            <pre><code class="language-python">img.show()</code></pre>
            <p>This opens the image in your system's default image viewer.</p>

            <h2>Complete Example</h2>
            <p>Here's a complete working script that combines everything above:</p>
            <pre><code class="language-python">from PIL import Image

# Open the image
img = Image.open(r"D:\images\turtle.png")

# Print properties
print(f"Resolution: {img.width} x {img.height} pixels")
print(f"Color mode: {img.mode}")
print(f"Channels: {len(img.getbands())}")

# Read pixels from the center
startRow = int(img.height / 2)
startCol = int(img.width / 2)

for y in range(startRow, startRow + 3):
    for x in range(startCol, startCol + 3):
        pixel = img.getpixel((x, y))
        print(f"{pixel} ", end="")
    print()

# Display it
img.show()</code></pre>

            <div class="info-box success">
                <strong>🎯 Try It Yourself</strong>
                Replace the file path with an image on your computer and run the script. Change the pixel-block coordinates to read from different parts of the image.
            </div>
        </div>

        <!-- ============ TUTORIAL 3: OPENCV CAMERA ============ -->
        <div id="tut3" runat="server" visible="false" class="tutorial-content">
            <p><strong>OpenCV</strong> (Open Source Computer Vision Library) is the industry standard for real-time image and video processing in Python. In this tutorial, you'll open your webcam, capture photos with a keypress, and record video files.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Open the webcam, read frames in a loop, capture a photo when the user presses a key, and record video to a file.
            </div>

            <h2>Step 1 — Import OpenCV</h2>
            <pre><code class="language-python">import cv2</code></pre>

            <h2>Step 2 — Open the Webcam</h2>
            <p><code>cv2.VideoCapture(0)</code> opens the default webcam. The number is the camera index — use 1 or 2 if you have multiple cameras.</p>
            <pre><code class="language-python">cam = cv2.VideoCapture(0)

if not cam.isOpened():
    print("Unable to open camera")
    exit()</code></pre>

            <div class="info-box warning">
                <strong>⚠️ First-time camera access</strong>
                Windows will ask for camera permission the first time you run this. Allow it, otherwise the script fails silently.
            </div>

            <h2>Step 3 — Read and Show Frames</h2>
            <p>A webcam gives you one frame at a time. To show a live video, we loop and display each frame:</p>
            <pre><code class="language-python">while True:
    result, image = cam.read()
    cv2.imshow('Captured Image', image)

    key = cv2.waitKey(1) &amp; 0xFF
    if key == ord('q'):
        break

cam.release()
cv2.destroyAllWindows()</code></pre>

            <p><code>cv2.waitKey(1)</code> waits 1ms for a key press. The <code>&amp; 0xFF</code> is a bitmask to keep only the lowest 8 bits (needed for cross-platform compatibility).</p>

            <h2>Step 4 — Capture a Photo</h2>
            <p>Save the current frame as an image file when the user presses <code>c</code>:</p>
            <pre><code class="language-python">if key == ord('c'):
    cv2.imwrite("myimage.png", image)
    print("Image saved.")</code></pre>

            <h2>Step 5 — Record a Video</h2>
            <p>Video recording needs a <code>VideoWriter</code> object. It takes a filename, a codec, frames-per-second, and the frame dimensions:</p>
            <pre><code class="language-python">fourcc = cv2.VideoWriter_fourcc(*'XVID')
h, w = image.shape[:2]
videoWriter = cv2.VideoWriter('myvideo.avi', fourcc, 20.0, (w, h))</code></pre>

            <p>Then inside the loop, write each frame:</p>
            <pre><code class="language-python">videoWriter.write(image)</code></pre>

            <p>When done recording:</p>
            <pre><code class="language-python">videoWriter.release()</code></pre>

            <h2>Complete Example</h2>
            <p>Press <code>c</code> to capture a photo, <code>z</code> to start/stop recording, <code>q</code> to quit:</p>
            <pre><code class="language-python">import cv2

cam = cv2.VideoCapture(0)
if not cam.isOpened():
    print("Unable to open camera")
    exit()

recording = False
videoWriter = None
fourcc = cv2.VideoWriter_fourcc(*'XVID')

while True:
    result, image = cam.read()
    cv2.imshow('Captured Image', image)

    if recording:
        videoWriter.write(image)

    key = cv2.waitKey(1) &amp; 0xFF

    if key == ord('c'):
        cv2.imwrite("myimage.png", image)
        print("Image saved.")

    elif key == ord('z'):
        if not recording:
            h, w = image.shape[:2]
            videoWriter = cv2.VideoWriter('myvideo.avi', fourcc, 20.0, (w, h))
            recording = True
            print("Recording started...")
        else:
            videoWriter.release()
            recording = False
            print("Recording stopped. Saved to myvideo.avi")

    elif key == ord('q'):
        break

if recording:
    videoWriter.release()

cam.release()
cv2.destroyAllWindows()</code></pre>

            <div class="info-box success">
                <strong>🎯 Try It Yourself</strong>
                Change the video codec, adjust the FPS, or add a filter to the frame before saving. Try <code>cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)</code> to record in grayscale.
            </div>
        </div>

        <!-- ============ TUTORIAL 4: AUDIO ============ -->
        <div id="tut4" runat="server" visible="false" class="tutorial-content">
            <p><strong>PyAudio</strong> lets you capture audio from your microphone and play it back or save it as a WAV file. This tutorial covers recording microphone audio and saving it in the standard WAV format.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Understand audio parameters (sample rate, channels, chunk size), open a microphone stream, record audio, and save it to a WAV file.
            </div>

            <h2>Step 1 — Import Libraries</h2>
            <pre><code class="language-python">import pyaudio
import wave</code></pre>

            <h2>Step 2 — Understand Audio Parameters</h2>
            <p>Before recording, we set up how the audio will be captured. These are the key settings:</p>
            <table>
                <tr>
                    <th>Parameter</th>
                    <th>Meaning</th>
                    <th>Typical Value</th>
                </tr>
                <tr><td><code>chunk</code></td><td>Number of samples read at a time</td><td>1024 or 4096</td></tr>
                <tr><td><code>format</code></td><td>Sample data type (bit depth)</td><td>pyaudio.paInt16 (16-bit)</td></tr>
                <tr><td><code>channel</code></td><td>1 = mono, 2 = stereo</td><td>1 (mono)</td></tr>
                <tr><td><code>rate</code></td><td>Samples per second (Hz)</td><td>44100 (CD quality)</td></tr>
            </table>

            <p>Setup:</p>
            <pre><code class="language-python">chunk = 4096
format = pyaudio.paInt16
channel = 1
rate = 44100
seconds = 10
outputFile = "mysound.wav"</code></pre>

            <h2>Step 3 — Open the Audio Stream</h2>
            <p>Create a PyAudio object and open an input stream from the microphone:</p>
            <pre><code class="language-python">p = pyaudio.PyAudio()
stream = p.open(
    format=format,
    channels=channel,
    rate=rate,
    input=True,
    frames_per_buffer=chunk
)</code></pre>

            <h2>Step 4 — Record Audio</h2>
            <p>Read chunks in a loop until we have enough for the total duration:</p>
            <pre><code class="language-python">frames = []
print("Recording started...")

for i in range(0, int(rate / chunk * seconds)):
    data = stream.read(chunk)
    frames.append(data)

print("Recording finished.")</code></pre>

            <p>The formula <code>rate / chunk * seconds</code> gives the number of chunks needed. For example: <code>44100 / 4096 * 10 ≈ 108</code> chunks.</p>

            <h2>Step 5 — Close the Stream</h2>
            <p>Always release the microphone when done:</p>
            <pre><code class="language-python">stream.stop_stream()
stream.close()
p.terminate()</code></pre>

            <h2>Step 6 — Save as WAV</h2>
            <p>WAV is the standard uncompressed audio format. The <code>wave</code> module writes the recorded frames to disk:</p>
            <pre><code class="language-python">wf = wave.open(outputFile, 'wb')
wf.setnchannels(channel)
wf.setsampwidth(p.get_sample_size(format))
wf.setframerate(rate)
wf.writeframes(b''.join(frames))
wf.close()
print("Saved!")</code></pre>

            <h2>Complete Example</h2>
            <pre><code class="language-python">import pyaudio
import wave

chunk = 4096
format = pyaudio.paInt16
channel = 1
rate = 44100
seconds = 10
outputFile = "mysound.wav"

p = pyaudio.PyAudio()
stream = p.open(
    format=format,
    channels=channel,
    rate=rate,
    input=True,
    frames_per_buffer=chunk
)

frames = []
print("Recording started...")

for i in range(0, int(rate / chunk * seconds)):
    data = stream.read(chunk)
    frames.append(data)

print("Recording finished.")

stream.stop_stream()
stream.close()
p.terminate()

wf = wave.open(outputFile, 'wb')
wf.setnchannels(channel)
wf.setsampwidth(p.get_sample_size(format))
wf.setframerate(rate)
wf.writeframes(b''.join(frames))
wf.close()
print("Saved to", outputFile)</code></pre>

            <div class="info-box success">
                <strong>🎯 Try It Yourself</strong>
                Change <code>seconds</code> to record different durations. Try <code>channel = 2</code> for stereo recording. Play the WAV file with any media player to hear the result.
            </div>
        </div>

        <!-- ============ TUTORIAL 5: SCREEN RECORDING ============ -->
        <div id="tut5" runat="server" visible="false" class="tutorial-content">
            <p><strong>PyScreenRecorder</strong> is a simple library for capturing your screen as a video file, with optional mouse-cursor tracking. Perfect for making tutorial videos or software demos.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Record your screen to an MP4 file with customizable duration, FPS, resolution, and mouse-cursor styling.
            </div>

            <h2>Step 1 — Import the Library</h2>
            <pre><code class="language-python">from pyscreenrecorder import ScreenRecorder</code></pre>

            <h2>Step 2 — Basic Screen Recording</h2>
            <p>The simplest way to record your screen for 5 seconds:</p>
            <pre><code class="language-python">ScreenRecorder(
    filename="myrecording.mp4",
    duration=5,
    fps=30
)</code></pre>

            <h2>Step 3 — Recording Parameters Explained</h2>
            <table>
                <tr>
                    <th>Parameter</th>
                    <th>Meaning</th>
                </tr>
                <tr><td><code>filename</code></td><td>Output video file (MP4 recommended)</td></tr>
                <tr><td><code>duration</code></td><td>How long to record, in seconds</td></tr>
                <tr><td><code>fps</code></td><td>Frames per second (30 or 60 is standard)</td></tr>
                <tr><td><code>monitor_number</code></td><td>Which monitor to record if you have multiple</td></tr>
                <tr><td><code>resolution</code></td><td>Output resolution as (width, height)</td></tr>
                <tr><td><code>mouse</code></td><td>True to show cursor in the video</td></tr>
                <tr><td><code>mouse_color</code></td><td>Cursor color as (R, G, B) tuple</td></tr>
                <tr><td><code>mouse_size</code></td><td>Cursor radius in pixels</td></tr>
            </table>

            <h2>Step 4 — Advanced Recording with Mouse Tracking</h2>
            <p>Record with a bright red mouse cursor visible in the video:</p>
            <pre><code class="language-python">from pyscreenrecorder import ScreenRecorder

print("Recording started...")

ScreenRecorder(
    filename="tutorial_demo.mp4",
    duration=5,
    fps=60,
    monitor_number=1,
    resolution=(1280, 720),
    mouse=True,
    mouse_color=(255, 0, 0),
    mouse_size=10,
    mouse_thickness=3,
)

print("Recording finished.")</code></pre>

            <div class="info-box warning">
                <strong>⚠️ Performance tip</strong>
                Higher FPS and resolution make bigger files and use more CPU. For most tutorials, 30 FPS at 1280×720 is a good balance.
            </div>

            <div class="info-box success">
                <strong>🎯 Try It Yourself</strong>
                Record yourself opening a browser and browsing to a website. Try different mouse colors and sizes to see how it changes the recording.
            </div>
        </div>

        <!-- ============ TUTORIAL 6: ARCADE SPRITE ============ -->
        <div id="tut6" runat="server" visible="false" class="tutorial-content">
            <p><strong>Arcade</strong> is a modern Python library for creating 2D games. In this final tutorial, you'll build a sprite-sheet animation — the technique used in every 2D game to make characters walk, jump, and attack. This puts everything you've learned about images and timing together into an interactive experience.</p>

            <div class="info-box tip">
                <strong>💡 What you'll learn</strong>
                Create an Arcade game window, load a sprite sheet (multiple frames in one image), slice it into individual frames, and animate them at a controlled speed.
            </div>

            <h2>Step 1 — Import Arcade</h2>
            <pre><code class="language-python">import arcade</code></pre>

            <h2>Step 2 — Define Screen Constants</h2>
            <pre><code class="language-python">screenWidth = 800
screenHeight = 600
screenTitle = "Sprite Animation"

imagePath = r"D:\path\to\your\spritesheet.png"</code></pre>

            <h2>Step 3 — Understand Sprite Sheets</h2>
            <p>A <strong>sprite sheet</strong> is a single image containing multiple animation frames arranged in a grid. Instead of loading 8 separate files, we load one image and slice it into 8 frames.</p>
            <p>For example, a sprite sheet with 2 rows × 4 columns contains 8 frames of animation.</p>

            <h2>Step 4 — Create the Game Class</h2>
            <p>All Arcade games inherit from <code>arcade.Window</code>:</p>
            <pre><code class="language-python">class MyGame(arcade.Window):
    def __init__(self):
        super().__init__(screenWidth, screenHeight, screenTitle)</code></pre>

            <h2>Step 5 — Load and Slice the Sprite Sheet</h2>
            <pre><code class="language-python">        rowCount = 2
        columnCount = 4
        frameCount = rowCount * columnCount

        spriteSheet = arcade.load_spritesheet(imagePath)
        sheetWidth = spriteSheet.image.width
        sheetHeight = spriteSheet.image.height

        frameWidth = sheetWidth // columnCount
        frameHeight = sheetHeight // rowCount

        self.animationFrames = spriteSheet.get_texture_grid(
            (frameWidth, frameHeight),
            columnCount,
            frameCount,
        )</code></pre>

            <h2>Step 6 — Create the Sprite</h2>
            <p>Start with the first frame and place the sprite in the center of the screen:</p>
            <pre><code class="language-python">        self.sprite = arcade.Sprite(self.animationFrames[0])
        self.sprite.center_x = screenWidth // 2
        self.sprite.center_y = screenHeight // 2

        self.spriteList = arcade.SpriteList()
        self.spriteList.append(self.sprite)

        self.currentFrame = 0
        self.animationTime = 0
        self.frameDuration = 0.15  # seconds per frame</code></pre>

            <h2>Step 7 — Draw and Update</h2>
            <p>Arcade calls <code>on_draw()</code> every frame to render, and <code>on_update()</code> every frame to update state:</p>
            <pre><code class="language-python">    def on_draw(self):
        self.clear()
        self.spriteList.draw()

    def on_update(self, deltaTime):
        self.animationTime += deltaTime

        if self.animationTime &gt;= self.frameDuration:
            self.animationTime = 0
            self.currentFrame += 1

            if self.currentFrame &gt;= len(self.animationFrames):
                self.currentFrame = 0

            self.sprite.texture = self.animationFrames[self.currentFrame]</code></pre>

            <h2>Step 8 — Run the Game</h2>
            <pre><code class="language-python">game = MyGame()
arcade.run()</code></pre>

            <h2>Complete Example</h2>
            <pre><code class="language-python">import arcade

screenWidth = 800
screenHeight = 600
screenTitle = "Sprite Animation"
imagePath = r"D:\path\to\your\spritesheet.png"

class MyGame(arcade.Window):
    def __init__(self):
        super().__init__(screenWidth, screenHeight, screenTitle)

        rowCount = 2
        columnCount = 4
        frameCount = rowCount * columnCount

        spriteSheet = arcade.load_spritesheet(imagePath)
        sheetWidth = spriteSheet.image.width
        sheetHeight = spriteSheet.image.height

        frameWidth = sheetWidth // columnCount
        frameHeight = sheetHeight // rowCount

        self.animationFrames = spriteSheet.get_texture_grid(
            (frameWidth, frameHeight),
            columnCount,
            frameCount,
        )

        self.sprite = arcade.Sprite(self.animationFrames[0])
        self.sprite.center_x = screenWidth // 2
        self.sprite.center_y = screenHeight // 2

        self.spriteList = arcade.SpriteList()
        self.spriteList.append(self.sprite)

        self.currentFrame = 0
        self.animationTime = 0
        self.frameDuration = 0.15

    def on_draw(self):
        self.clear()
        self.spriteList.draw()

    def on_update(self, deltaTime):
        self.animationTime += deltaTime
        if self.animationTime &gt;= self.frameDuration:
            self.animationTime = 0
            self.currentFrame += 1
            if self.currentFrame &gt;= len(self.animationFrames):
                self.currentFrame = 0
            self.sprite.texture = self.animationFrames[self.currentFrame]

game = MyGame()
arcade.run()</code></pre>

            <div class="info-box success">
                <strong>🎉 Congratulations!</strong>
                You've reached the end of the course. You now know how to work with images, video, audio, and animations in Python. Build something amazing!
            </div>
        </div>

        <!-- Prev/Next -->
        <div class="tutorial-nav">
            <a runat="server" id="lnkPrev" class="nav-btn">
                <small>← Previous</small>
                <strong runat="server" id="lblPrev">Previous</strong>
            </a>
            <a runat="server" id="lnkNext" class="nav-btn next">
                <small>Next →</small>
                <strong runat="server" id="lblNext">Next</strong>
            </a>
        </div>

        <footer>
            <p><strong>PyLearn</strong> © 2026 — Learn Python Image &amp; Special Effects</p>
            <p>Built for CT050-3-2-WAPP · Asia Pacific University</p>
        </footer>

        <!-- Prism.js for syntax highlighting -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/prism.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-python.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-bash.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/plugins/toolbar/prism-toolbar.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/plugins/copy-to-clipboard/prism-copy-to-clipboard.min.js"></script>

    </form>
</body>
</html>
