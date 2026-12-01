<?php
require __DIR__ . '/purify.php';

function e(string $s): string { return htmlspecialchars($s, ENT_QUOTES, 'UTF-8'); }

function fmt_date(?string $d): string {
    return $d ? date('F j, Y', strtotime($d)) : '';
}

try {

    $pdo = new PDO(
    'pgsql:host=localhost;port=5432;dbname=tvc',
    getenv('DB_USER'),
    getenv('DB_PASSWORD'),
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
    ]
);

    $slug = $_GET['post'] ?? '';
    $post = null;

    // All published posts: used for the sidebar and for the home-page list
    $allPosts = $pdo->query(
        "SELECT title, slug, excerpt, content, author, published_at
        FROM posts
        WHERE is_published = TRUE
        ORDER BY published_at DESC"
    )->fetchAll();

    // Single post (only when ?post=... is present)
    if ($slug !== '') {
        $stmt = $pdo->prepare(
            "SELECT title, slug, excerpt, content, author, published_at
            FROM posts WHERE slug = :slug AND is_published = TRUE"
        );
        $stmt->execute(['slug' => $slug]);
        $post = $stmt->fetch();
        if (!$post) { http_response_code(404); }
    }

} catch (Throwable $err) {
    error_log('Blog DB error: ' . $err->getMessage());
    http_response_code(503);
    header('Content-Type: text/html; charset=utf-8');
    readfile(__DIR__ . '/about.html');
    exit;
}

$pageTitle = $post ? $post['title'] . ' | JC Blog' : 'JC Blog';
$pageDesc  = $post ? ($post['excerpt'] ?? '') : 'Latest posts';
?>
<!DOCTYPE html>
<html lang="en">
<?php
$base = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'])), '/') . '/';
// local:  /tvc/
// remote: /   (or /subfolder/ if you deploy there)
?>
<base href="<?= e($base) ?>">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= e($pageTitle) ?></title>
  <meta name="description" content="<?= e($pageDesc) ?>">
  <!-- <style>
    .blog-layout { display: flex; gap: 2rem; align-items: flex-start; }
    .main-left   { flex: 0 0 260px; }
    .main-right  { flex: 1; min-width: 0; }

    .side-nav ul { list-style: none; margin: 0; padding: 0; }
    .side-nav li { margin: 0 0 .75rem; }
    .side-nav a { text-decoration: none; display: block; }
    .side-nav a:hover .side-title { text-decoration: underline; }
    .side-nav .side-title { display: block; }
    .side-nav .side-date { display: block; font-size: .85rem; color: #666; }
    .side-nav a.active .side-title { font-weight: bold; }

    .post-body img { max-width: 100%; height: auto; }

    @media (max-width: 700px) {
      .blog-layout { flex-direction: column; }
      .main-left { flex: none; width: 100%; }
    }
  </style> -->
<link rel="icon" type="image/x-icon" href="images/TVC-favicon.png">
<link type="text/css" rel="stylesheet" href="styles/styles.css">
</head>
<body>
  <?php require 'header.php'; ?>

  <div class="main-content">

    <!-- LEFT: side nav -->
    <div class="main-left">
      <nav aria-label="All articles">
      <?php if (!$allPosts): ?>
        <p>No posts yet.</p>
      <?php else: ?>
        <ul>
          <?php foreach ($allPosts as $p): ?>
            <li class='c'>
              <a href="index.php?post=<?= urlencode($p['slug']) ?>"
                 class="<?= $p['slug'] === $slug ? 'active' : '' ?>">
                <span class="side-title"><?= e($p['title']) ?></span>
                <span class="side-date"><?= e(fmt_date($p['published_at'])) ?></span>
              </a>
            </li>
          <?php endforeach; ?>
        </ul>
      <?php endif; ?>
      </nav>
    </div>

    <!-- RIGHT: main content -->
    <div class="main-right">

      <?php if ($slug !== '' && !$post): ?>
        <p>Post not found. <a href="index.php">&larr; All posts</a></p>

      <?php elseif ($post): ?>
          <div class="blog-post">
            <article class='article'>
              <header>
                <h2><a href="index.php?post=<?= urlencode($post['slug']) ?>"><?= e($post['title']) ?></a></h2>
                <h3><?= e($post['author']) ?></h3>
                <h3><?= e(fmt_date($post['published_at'])) ?></h3>
              </header>
                <div class="article-text-body">
                  <p ><?= purify_html($post['content']) ?></p>
                </div>
            </article>  
          </div>

      <?php else: ?>
        <?php if (!$allPosts): ?>
          <p>No posts yet.</p>
        <?php endif; ?>
        <?php foreach ($allPosts as $p): ?>
          <div class="blog-post">
            <article class='article'>
              <header>
                <h2><a href="index.php?post=<?= urlencode($p['slug']) ?>"><?= e($p['title']) ?></a></h2>
                <h3><?= e($p['author']) ?></h3>
                <h3><?= e(fmt_date($p['published_at'])) ?></h3>
              </header>
                <div class="article-text-body">
                  <p ><?= purify_html($p['content']) ?></p>
                </div>
            </article>  
          </div>
        <?php endforeach; ?>
      <?php endif; ?>
      <?php include 'footer.php'; ?>

    </div>
  </div>

</body>
</html>

