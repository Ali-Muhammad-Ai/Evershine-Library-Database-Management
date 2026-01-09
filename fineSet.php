<?php
session_start();
if ($_GET['setting'] == 'memberFine') {
    $goldFees = $_POST['goldFees'];
    $silverFees = $_POST['silverFees'];
    $platinumFees = $_POST['platinumFees'];
    $admin_name = $_SESSION['adminUser'];
    $host = "localhost";
    $user = "root";
    $password = "";
    $dbname = "library_user";
    $conn = mysqli_connect($host, $user, $password, $dbname);
    if ($conn) {
        $memberFeesSilver = "UPDATE `member_fees` SET `membership_level_fees`= $silverFees WHERE membership_fees_id = 1";
        $memberFeesGold = "UPDATE `member_fees` SET `membership_level_fees`='$goldFees' WHERE membership_fees_id = 2";
        $memberFeesPlatinum = "UPDATE `member_fees` SET `membership_level_fees`='$platinumFees' WHERE membership_fees_id = 3";
        $memberFeesSilverRun = mysqli_query($conn,$memberFeesSilver);
        $memberFeesGoldRun = mysqli_query($conn,$memberFeesGold);
        $memberFeesPlatinumRun = mysqli_query($conn,$memberFeesPlatinum);
        if ($memberFeesSilverRun && $memberFeesGoldRun && $memberFeesPlatinumRun) {
            header('location: admin.php#settings');
        }else {
            echo "Error 404";
        }
    }
} elseif ($_GET['setting'] == 'bookFine') {
    $bookFine = $_POST['bookFine'];
}
