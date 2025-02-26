<?php
include 'koneksi.php';

$genre = isset($_GET['genre']) ? $_GET['genre'] : '';

if (!empty($genre)){
    $sql = "SELECT * FROM film WHERE genre LIKE '%$genre%' ORDER BY id ASC";     
} else{
    $sql = "SELECT * FROM film ORDER BY id ASC";
}

$result =  $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="assets/img/logo_incinema.png">
    <title>InCinema</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <!-- Container utama untuk header dan slider -->
    <div class="main-container">
        <!-- Header -->
     <?php include 'assets/bagan/header.php'?>

        <!-- Slider Iklan -->
        <div class="slider-container">
            <div class="slider">
                <div class="slide">
                    <img src="assets/img/iklan/p1.jpg" alt="Iklan 1">
                </div>
                <div class="slide">
                    <img src="assets/img/iklan/p2.jpg" alt="Iklan 2">
                </div>
                <div class="slide">
                    <img src="assets/img/iklan/p3.jpeg" alt="Iklan 3">
                </div>
            </div>
        </div>

        <!-- Foto Poster Film di bawah Slider -->
        <br>
        <center><h1>Sedang Tayang</h1></center>
        <div class="poster-container">
        <?php while ($row = $result->fetch_assoc()): ?>
            <div class="poster">
                <img src= "<?php echo $row['poster'];?>" alt="Poster Film 1" >
                <a href="film.php?id=<?php echo $row['id'];?>" class="film-button">Lihat Film</a>
            </div>
            <?php endwhile ?>
    </div>
 
</div>
        <!-- Footer Section -->
        <?php include 'assets/bagan/footer.php'?>
        
    </div>

    <script src="assets/js/script.js"></script>
    <script src="assets/js/button.js"></script>
</body>
</html>