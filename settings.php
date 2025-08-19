<?php

// Данные для подключения к БД
$host = '127.0.0.1';
$user = 'root';
$pass = '';
$db   = 'phpVacancy';

// Подключение к БД
$link = mysqli_connect($host, $user, $pass, $db);

if (!$link) {
    die("Connection failed: " . mysqli_connect_error());
}

?>