<?php require 'header.php'; ?>


<!-- MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - 
 MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - -->
 
<div class="main-content">

    <!-- LEFT COLUMN: ARTICLES NAVIGATION - -->
    <div class="main-left">
        <ul>
            <?php
            include 'db_connect.php';
            $query = "SELECT * FROM posts ORDER BY postid DESC";
            $result = pg_query($dbconn, $query) or die('query failed: ' . preg_last_error());
            if (!$result) {
                die("Error" . pg_last_error($dbconn));
            }

            while ($row = pg_fetch_assoc($result)) {
                $title = $row['title'];
                $pubdate = strtotime($row['publication_date']);
                $date = date('m-d-Y', $pubdate);
                echo "<li class='c'><a href='#" . htmlspecialchars($title) . "'>" . htmlspecialchars($title) . " " . htmlspecialchars($date) . "</a></li>";
            }
            ?>
        </ul>
    </div>

    <!-- RIGHT COLUMN: ARTICLES - -->
    <div class="main-right">
        <?php
        include 'db_connect.php';
        $query = "SELECT * FROM posts ORDER BY postid DESC";
        $result = pg_query($dbconn, $query) or die('query failed: ' . preg_last_error());
        if (!$result) {
            die("Error" . pg_last_error($dbconn));
        }            
        while ($row = pg_fetch_assoc($result)) {
            $postid = $row['postid'];
            $title = $row['title'];
            $author = $row['author'];
            $pubdate = strtotime($row['publication_date']);
            $formatted_time = date('F j, Y g:ia', $pubdate);
            $article_image_src = "images/article-pictures/article-" . $postid . "-image.jpeg"; 
            $content = $row['content'];
            $escaped_text = htmlspecialchars($content, ENT_QUOTES, 'UTF-8');
            $final_content = nl2br($escaped_text);
            echo "<div id='" . htmlspecialchars($title) . "' class='article-post'>";
            echo "<article class='article-1'>";
            echo "<header>";
            echo "<h1>" . htmlspecialchars($title) . "</h1>";
            echo "<h3> By " . htmlspecialchars($author) . "</h3>";
            echo "<h3>" . htmlspecialchars($formatted_time) . " EST </h3>";
            echo "</header>";
            if (file_exists($article_image_src)) {
                echo '<img  class="article-image"  src="' . htmlspecialchars($article_image_src) . '" alt="image describing article" />';
            }
            echo "<article class='article-text-body'>";
            echo "<p style = 'white-space: pre-line;'>";
            echo $content;
            echo "</p>";
            echo "</article>";
            echo "</article>";
            echo "</div>";
        }
        ?>
    </div>
</div>

<!-- MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - 
 MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - MAIN BLOGS BODY - -->

 <?php require 'footer.php'; ?>