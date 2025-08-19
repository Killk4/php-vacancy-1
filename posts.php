<?php
require_once './settings.php';

// Если нажата кнопка темы (получение спика поддтем)
if (isset($_POST['subtheme'])) {
    $subthemes = mysqli_query($link, "SELECT id, title FROM subthemes WHERE theme = ".$_POST['theme_id']);
    $subthemes = mysqli_fetch_all($subthemes, MYSQLI_ASSOC);
    echo json_encode($subthemes);
}

// Если нажата кнопка подтемы (получение содержания)
if (isset($_POST['content'])) {
    $content = mysqli_query($link, "SELECT id, content FROM subthemes WHERE id = ".$_POST['subtheme_id']);
    $content = mysqli_fetch_all($content, MYSQLI_ASSOC);
    echo json_encode($content);
}

?>