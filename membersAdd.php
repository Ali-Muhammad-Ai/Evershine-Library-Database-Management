<?php
$host = "localhost";
$user = "root";
$password = "";
$dbname = "library_user";
$conn = mysqli_connect($host, $user, $password, $dbname);
if ($conn) {
    $memberName = $_POST['memberName'];
    $memberContact = $_POST['memberContact'];
    $memberAddress = $_POST['memberAddress'];
    $memberMembershipLevel = $_POST['memberMembershipLevel'];
    $memberFeesPrepaidFetch = $_POST['memberfeesprepaid'];

    if ($memberMembershipLevel == "Silver") {
        $memberMembershipLevel = 1;
    } else if ($memberMembershipLevel == "Gold") {
        $memberMembershipLevel = 2;
    } else if ($memberMembershipLevel == "Platinum") {
        $memberMembershipLevel = 3;
    } else {
        $memberMembershipLevel = "Error: 404";
    }
    do {
        $randGenerate = rand(1111, 999999);
        $pinCheck = "SELECT member_pin FROM `members` WHERE member_pin = '$randGenerate'";
        $pinResult = mysqli_query($conn, $pinCheck);
    } while (mysqli_num_rows($pinResult) > 0);

    // Set the default timezone (important for accurate date calculations)
    date_default_timezone_set('Asia/Karachi'); // Replace with your timezone

    // 1. Create a DateTimeImmutable object for the current date and time
    $current_date = new DateTimeImmutable();

    // 2. Define the number of days to add
    $days_to_add = $memberFeesPrepaidFetch;

    // 3. Create a DateInterval object to represent the period to add
    $interval = new DateInterval('P' . $days_to_add . 'M'); // P10D means a period of 10 days

    // 4. Add the interval and store the *new* date in a different variable
    $new_date = $current_date->add($interval);
    $memberFeesPrepaid = $new_date->format('Y-m-d');

    $insMember = "INSERT INTO `members`(`member_name`, `member_phone_no`, `member_home_address`, `membership_level`, `member_pin`,`Fees_Date`,`books_taken`) VALUES ('$memberName','$memberContact','$memberAddress',$memberMembershipLevel,$randGenerate,'$memberFeesPrepaid',0)";
    $addMember = mysqli_query($conn, $insMember);
    if ($addMember) {
        header("location: admin.php#membersAdd");
    }
}