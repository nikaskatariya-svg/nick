# IndTube.com

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IndTube - Video Sharing Platform</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>
        <h1>Welcome to IndTube</h1>
        <nav>
            <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#upload">Upload Video</a></li>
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
            <div class="trending-videos">
                <video controls>
                    <source src="trending1.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
                <video controls>
                    <source src="trending2.mp4" type="video/mp4">
                    Your browser does not support the video tag.
                </video>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2023 IndTube.com. All rights reserved.</p>
        <p><a href="#contact">Contact Us</a></p>
    </footer>
</body>
</html>
