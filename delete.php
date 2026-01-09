<?php
$host = "localhost";
$user = "root";
$password = "";
$dbname = "library_user";
$conn = mysqli_connect($host, $user, $password, $dbname);
if ($conn) {
    $del = $_GET['del'];
    if ($del == 'member') {
        $memberId = $_GET["id"];
        $delMember = "DELETE FROM `members` WHERE member_id=$memberId";
        $delRun = mysqli_query($conn, $delMember);
        if ($delRun) {
            header("location: admin.php#membersAdd");
        }
    }
    elseif ($del == 'book') {
        $bookId = $_GET["id"];
        $delBook = "DELETE FROM `books` WHERE book_id=$bookId";
        $delRun = mysqli_query($conn, $delBook);
        if ($delRun) {
            header('location: admin.php');
        }
    }
}
