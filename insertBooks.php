<?php
$host = "localhost";
$user = "root";
$password = "";
$dbname = "library_user";
$conn = mysqli_connect($host, $user, $password, $dbname);
if ($conn) {
    $bookTitleInput = htmlspecialchars($_POST['bookTitleInput']);
    $bookAuthorInput = htmlspecialchars($_POST['bookAuthorInput']);
    $bookImageInput = $_POST['bookImageInput'];
    $bookCategoryInput = $_POST['bookCategoryInput'];
    $bookDescriptionInput =htmlspecialchars($_POST['bookDescriptionInput']);
    $insertBooks = "INSERT INTO `books`(`book_title`, `book_author`, `book_img`, `book_category`, `book_description`) VALUES ('$bookTitleInput','$bookAuthorInput','$bookImageInput','$bookCategoryInput','$bookDescriptionInput')";
    $run = mysqli_query($conn, $insertBooks);
    if ($run) {
        header("location: admin.php#booksAdd");
    }
}
