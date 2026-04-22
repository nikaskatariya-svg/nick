# YSVTube - Video Sharing Platform

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YSVTube - Share Your Videos</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>
        <h1>Welcome to YSVTube</h1>
        <nav>
            <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#upload">Upload</a></li>
                <li><a href="#trending">Trending</a></li>
                <li><a href="#contact">Contact Us</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section id="home">
            <h2>Featured Videos</h2>
            <div class="video-container">
                <video controls>
                    <source src="video1.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
                <video controls>
                    <source src="video2.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
        </section>

        <section id="upload">
            <h2>Upload Your Video</h2>
            <form action="upload.php" method="post" enctype="multipart/form-data">
                <label for="videoTitle">Video Title:</label>
                <input type="text" id="videoTitle" name="videoTitle" required>
                
                <label for="videoFile">Select Video:</label>
                <input type="file" id="videoFile" name="videoFile" accept="video/*" required>
                
                <input type="submit" value="Upload Video">
            </form>
        </section>

        <section id="trending">
            <h2>Trending Videos</h2>
            <div class="video-list">
                <article>
                    <h3>Trending Video 1</h3>
                    <video controls>
                        <source src="trending1.mp4" type="video/mp4">
                        Your browser does not support the video tag.
                    </video>
                </article>
                <article>
                    <h3>Trending Video 2</h3>
                    <video controls>
                        <source src="trending2.mp4" type="video/mp4">
                        Your browser does not support the video tag.
                    </video>
                </article>
            </div>
        </section>
    </main>

    <footer>
        <section id="contact">
            <h2>Contact Us</h2>
            <p>Email: support@ysvtube.com</p>
        </section>
        <p>&copy; 2023 YSVTube. All rights reserved.</p>
    </footer>
</body>
</html>
