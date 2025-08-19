<?php

require_once './settings.php';

?>

<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
  <link rel="stylesheet" href="./style.css">

  <title>База знаний</title>
</head>
<body>

<div class="container-fluid">
  <div class="row">
    <div class="col-3">
      <h3>Темы</h3>

      <ul class="list-group themes-group">
      <?php
        $all_themes = mysqli_query($link, "SELECT * FROM themes");
        while ($theme = mysqli_fetch_assoc($all_themes)) {
          ?><li class="list-group-item themes" id="theme_<?php echo $theme['id'] ?>"><?php echo $theme['title']; ?></li><?php
        }
      ?>
      </ul>
    </div>

    <div class="col-3">
      <h3>Подтемы</h3>

      <ul class="list-group subtheme-group">

      </ul>
  </div>

    <div class="col-6">
      <h3>Содержание</h3>
      <p id="contents"></p>
  </div>
  </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js" integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="./main.js"></script>
</body>
</html>