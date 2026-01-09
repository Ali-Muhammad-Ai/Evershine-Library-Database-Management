<?php
session_start();
$admin_name = $_SESSION['adminUser'];
$host = "localhost";
$user = "root";
$password = "";
$dbname = "library_user";
$conn = mysqli_connect($host, $user, $password, $dbname);
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $admin_name; ?>'s' Admin Panel</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        img {
            width: 100%;
        }

        a,
        li {
            text-decoration: none;
            list-style: none;
            color: inherit;
        }

        input:-webkit-autofill,
        input:-webkit-autofill:hover,
        input:-webkit-autofill:focus,
        textarea:-webkit-autofill,
        textarea:-webkit-autofill:hover,
        textarea:-webkit-autofill:focus,
        select:-webkit-autofill,
        select:-webkit-autofill:hover,
        select:-webkit-autofill:focus {
            /* Use an inset box-shadow to cover the browser's default background */
            -webkit-box-shadow: 0 0 0px 1000px #4a4b4fff inset !important;
            /* Optional: Change the text color to match your design */
            -webkit-text-fill-color: white !important;
            /* Optional: Add a transition delay to prevent a quick flash of the default color */
            transition: background-color 5000s ease-in-out 0s;
        }

        /* For Chrome, Safari, Edge, Opera */
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button {
            -webkit-appearance: none;
            /* Hide default appearance */
            margin: 0;
        }


        .welcome_message {
            position: fixed;
            z-index: 999;
            top: 0;
            left: 0;
            width: 100%;
            height: 100vh;
            pointer-events: none;
            animation: welcomePopUp 5s forwards ease-in-out;
        }

        ::-webkit-scrollbar {
            display: none;
        }

        @keyframes welcomePopUp {
            0% {
                transform: translateX(100%);
                color: gray;
            }

            10% {
                transform: scale(1);
                color: red;
            }

            20% {
                transform: scale(1.1);
                color: silver;
            }

            25% {
                transform: scale(1);
                color: silver;
            }

            50% {
                transform: scale(1.1);
                color: red;
            }

            75% {
                transform: scale(1);
                color: silver;
            }

            85% {
                transform: scale(1);
                color: silver;
            }

            100% {
                transform: translateX(-100%);
                color: white;
            }
        }

        .welcome_text {
            position: absolute;
            z-index: 999;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            font-size: 2rem;
            border-radius: 20px;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
        }

        .weight {
            font-weight: 900;
            font-size: 1.2em;
        }


        /* ========== Inner Body ========== */
        .admin-inner-body {
            display: flex;
            flex-direction: column;
            height: 100vh;
            width: 100%;
            background-color: black;
            color: white;
        }

        .header {
            width: 100%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 20px;
            background-color: #313336;
            border-radius: 0 0 20px 20px;
            box-shadow: 0 0 40px rgba(255, 255, 255, 0.7);
            animation: rgb-lights 5s forwards infinite ease-in-out;
        }

        .header p span {
            font-size: 2rem;
            font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;
            font-weight: 900;
        }

        .logout-button {
            padding: 10px 15px;
            background-color: #cc0404ff;
            border: 2px solid black;
            border-radius: 10px;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
            transition: all 0.2s ease-in-out;
        }

        .logout-button:hover {
            transform: scale(1.04);
        }

        .main-body {
            display: flex;
            flex-direction: column;
        }

        .main-body-heading {
            width: 100%;
            height: 100%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            font-size: 2rem;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
        }

        .main-body-content {
            background-color: #28282b;
            padding: 10px;
            border-radius: 20px 20px 0 0;
            height: max-content;
        }

        .body-center-nav {
            display: flex;
            gap: 0.8rem;
            font-size: 1rem;
            justify-content: center;
            align-items: center;
            font-family: Verdana, Geneva, Tahoma, sans-serif;
            margin-bottom: 10px;
        }

        .body-center-nav a {
            height: 100%;
            padding: 15px;
            display: flex;
            gap: 8px;
            justify-content: center;
            align-items: center;
            background-color: #3b4255ff;
            border-radius: 10px;
            transition: all 0.2s ease-in-out;
        }

        .active {
            background-color: #e67e22 !important;
        }

        .body-center-nav a:hover {
            transform: scale(1.07);
        }

        .books-add-items {
            display: grid;
            grid-template-columns: auto max-content;
        }

        .right-side-book-display {
            width: 250px;
            height: 400px;
            background-color: #d2e1fa;
            display: flex;
            flex-direction: column;
            color: black;
            justify-content: space-between;
            padding: 10px;
            border-radius: 20px;
        }

        .display-image {
            width: 200px;
            height: 250px;
            margin-inline: auto;
            border-radius: 10px;
            background-color: #b504cc;
        }

        .book-title-display {
            font-size: 1.3rem;
            font-weight: 900;
            overflow: hidden;
            white-space: nowrap;
            text-overflow: ellipsis;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
        }

        .book-text-gray-display {
            color: gray;
            font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;
        }

        .book-information {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .bottom-book-information {
            display: flex;
            justify-content: space-between;
        }

        .category-display {
            margin: 10px 0px;
            background-color: #e67e22;
            width: max-content;
            padding: 3px 10px;
            border-radius: 20px;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
        }

        .display-information-value {
            color: #404659ff;
        }

        /* ========== Group Of Addming Book Information ========== */
        .content-container {
            padding: 0 20px;
        }

        .books-add-items form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .group-of-addingbook-information {
            display: flex;
            flex-direction: column;
            width: 50%;
            gap: 8px;
        }

        .group-of-addingbook-information input {
            background-color: #4a4b4fff;
            color: white;
            border-radius: 5px;
            padding: 10px;
            border: none;
        }

        #categorySelect {
            padding: 8px;
            border-radius: 10px;
            border: 1px solid white;
            color: white;
            background: #272d3dff;
        }

        .books-add-items form>button {
            padding: 13px 30px;
            margin-block: auto;
            height: max-content;
            cursor: pointer;
            font-size: 1.2rem;
            border-radius: 10px;
            background-color: #313336;
            color: white;
            border: 1px solid white;
            transition: all 0.1s ease-in-out;
        }

        .books-add-items form>button:hover {
            transform: scale(1.06);
            color: black;
            background-color: whitesmoke;
        }

        .record-display-container {
            display: flex;
            gap: 20px;
            flex-direction: column;
            padding: 60px 10px 30px 10px;
        }

        .record-display-header {
            font-size: 2rem;
            font-family: Arial, Helvetica, sans-serif;
            font-weight: 700;
        }

        .no_of_collection {
            font-size: 0.9rem;
            color: gray;
        }

        .record-display-card {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px;
            font-size: 1rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #464849ff;
            border-radius: 6px;
        }

        .record-display-details {
            display: flex;
            gap: 10px;
        }

        .record-display-book-title {
            font-weight: 700;
        }

        .record-display-book-author span {
            color: #9c9c9cff;
            font-weight: 400;
        }

        .record-display-book-author {
            font-weight: 500;
        }

        .record-display-book-category span {
            color: #9c9c9cff;
            font-weight: 500;
        }

        .record-display-book-category {
            font-weight: 700;
        }

        .record-display-edit {
            display: flex;
            gap: 10px;
            justify-content: center;
            align-items: center;
        }

        .record-display-edit a {
            padding: 8px 20px;
            border-radius: 5px;
        }

        /* ======== Members Add Styling ======== */
        #memberShipLevel {
            padding: 8px;
            background-color: #272d3dff;
            color: white;
            border-radius: 10px;
        }

        /* ======== Members Fine / Books Fine / Books History ======== */
        .tableHeading {
            width: 80%;
            margin-bottom: 10px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .tableHeading p span {
            font-weight: 900;
        }

        .content-container table {
            border: 1px solid gray;
            border-collapse: collapse;
            width: 100%;
        }

        .content-container table thead {
            display: table-header-group;
            text-align: left;
            font-weight: 800;
            font-size: 1.2rem;
            vertical-align: middle;
            font-family: 'Segoe UI', sans-serif;
        }

        .content-container table tbody {
            display: table-row-group;
            border: 1px solid gray;
            /* margin-top: 10px; */
        }

        tr {
            display: table-row;
        }

        th,
        td {
            border: 1px solid #555;
            padding: 10px;
            text-align: left;
        }

        .emptyTableMessage {
            column-span: all;
            text-align: center;
            color: #2ecc71;
            font-size: 1.2rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* ======== Settings ======== */
        .setting {
            display: flex;
            flex-direction: column;
            gap: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .settingHeading {
            font-size: 2rem;
        }

        .FineSet {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .fineSetNumber {
            width: 50px;
            padding: 10px;
            text-align: center;
            border: none;
            border-radius: 5px;
        }

        .fineSetNumber:focus {
            outline: none;
        }

        .fineSetButton {
            padding: 8px 15px;
            border-radius: 5px;
            width: 80px;
            color: white;
            border: none;
            cursor: pointer;
            background-color: #e67e22;
            transition: all 0.3s ease-in-out;
        }

        .fineSetButton:hover {
            background-color: orangered;
        }

        .membersFine {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .memberFormSetTag {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .memberFinePara {
            color: #b9b9b9ff;
        }
    </style>
</head>

<body>
    <!-- =========== Welcome Text =========== -->
    <div style="display: none;" id="welcomePopUp" class="welcome_message">
        <div class="welcome_text">
            <h1>Welcome! <span class="weight"><?php echo $admin_name; ?></span></h1>
        </div>
    </div>

    <!-- =========== Admin Control Panel =========== -->
    <div class="admin-inner-body">

        <!-- =========== Header =========== -->
        <div class="header">
            <p><span>Admin Panel</span><?php echo $admin_name; ?>&copy;</p>
            <a href="logout.php" class="logout-button" onclick="localStorage.removeItem('hasVisited')">Logout</a>
        </div>

        <!-- =========== Hero Header =========== -->
        <div class="main-body">
            <div class="main-body-heading">
                <p class="heading">Books Catalog</p>
            </div>
            <div class="main-body-content">
                <div class="body-center-nav">
                    <a href="#booksAdd" onclick="showTabs(event,'booksAdd')" id="booksAdd" class="tabBtn">📚 Books</a>
                    <a href="#membersAdd" onclick="showTabs(event,'membersAdd')" id="membersAdd" class="tabBtn"><i class="fa-solid fa-people-group" style="color: #FFD43B;"></i>Members</a>
                    <a href="#membersFine" onclick="showTabs(event,'membersFine')" id="membersFine" class="tabBtn"><i class="fa-solid fa-person-circle-exclamation" style="color: #63E6BE;"></i>Members Fine</a>
                    <a href="#booksHistory" onclick="showTabs(event,'booksHistory')" id="booksHistory" class="tabBtn"><i class="fa-solid fa-clock-rotate-left" style="color: #0091ff;"></i>Books History</a>
                    <a href="#booksFine" onclick="showTabs(event,'booksFine')" id="booksFine" class="tabBtn">📜 Books Fine</a>
                    <a href="#settings" onclick="showTabs(event,'settings')" id="settings" class="tabBtn"><i class="fa-solid fa-gear" style="color: #6f7f8b;"></i>Settings</a>
                </div>
                <div class="content-container">
                </div>
            </div>
        </div>
    </div>

    <script>
        const mainBody = document.querySelector('.content-container');
        const welcome_message = document.getElementById("welcomePopUp");
        const hasVisited = localStorage.getItem('hasVisited', true);

        if (!hasVisited) {
            welcome_message.style.display = "block";
            localStorage.setItem('hasVisited', true);
        } else {
            welcome_message.style.display = "none";
        }

        function handleHash() {
            // Get the hash from the URL (e.g., "#settings")
            const hash = window.location.hash.substring(1);

            // List of valid tab IDs you want to allow
            const validTabs = ['booksAdd', 'membersAdd', 'membersFine', 'booksFine', 'booksHistory', 'settings'];

            if (hash && validTabs.includes(hash)) {
                // If a valid hash exists, open that tab
                showTabs('e', hash);
            } else {
                // Default to booksAdd if no hash or invalid hash
                showTabs('e', 'booksAdd');
            }
        }

        function showTabs(event, tabName) {
            if (event === 'e') {
                mainBody.innerHTML = "";
            } else if (event = event) {
                event.preventDefault();
            }
            document.querySelectorAll('.tabBtn').forEach(b => b.classList.remove('active'))
            const tabBtn = document.getElementById(tabName);
            if (tabBtn) {
                tabBtn.classList.add("active");
            }

            mainBody.innerHTML = "";

            if (tabName === 'booksAdd') {
                booksAdd()
            } else if (tabName === 'membersAdd') {
                membersAdd()
            } else if (tabName === 'membersFine') {
                membersFine()
            } else if (tabName === 'booksFine') {
                booksFine()
            } else if (tabName === 'booksHistory') {
                booksHistory()
            } else if (tabName === 'settings') {
                settings()
            }
        }

        function booksAdd() {
            <?php if ($conn) {
                // ============ Select All Books ============
                $selectBooks = "SELECT * FROM `books` ORDER BY RAND() LIMIT 20;";
                $selectAllBooks = "SELECT book_id FROM `books`";
                $booksRun = mysqli_query($conn, $selectBooks);
                $booksAllCount = mysqli_query($conn, $selectAllBooks);
            } ?>
            const booksAddHtml = `<!-- =========== Book Add Item =========== -->
                    <div class="books-add-items">
                        <form method="post" action="insertBooks.php" enctype="multipart/form-data">
                            <div class="group-of-addingbook-information">
                                <label>Book Name:</label>
                                <input type="text" name="bookTitleInput" placeholder="Title..." class="input-message" id="bookTitleAdd" required>
                            </div>
                            <div class="group-of-addingbook-information">
                                <label>Book Auhtor:</label>
                                <input type="text" name="bookAuthorInput" placeholder="Author....." id="bookAuthorAdd" class="input-message" required>
                            </div>

                            <div class="group-of-addingbook-information">
                                <label>Book Image:</label>
                                <input type="text" name="bookImageInput" placeholder="Image url...." id="bookImageAdd" class="input-message" required>
                            </div>
                            <div class="group-of-addingbook-information">
                                <label>Book Description:</label>
                                <input type="text" name="bookDescriptionInput" placeholder="Description...." id="bookDescriptionAdd" class="input-message" required>
                            </div>

                            <div class="group-of-addingbook-information" style="width: max-content;">
                                <label>Book Category:</label>
                                <select name="bookCategoryInput" id="categorySelect" required>
                                    <option hidden value="">--Please choose a category--</option>
                                    <option value="Fiction">Fiction</option>
                                    <option value="Non-fiction">Non-Fiction</option>
                                    <option value="Murder Mystery">Murder Mystery</option>
                                    <option value="History">History</option>
                                </select>
                            </div>
                            <button style="width: max-content;">Add Book</button>
                        </form>

                        <!-- =========== Right Book Display =========== -->
                        <div class="right-side-book-display">
                            <img src="" id="bookImageDisplay" alt="Book Image" class="display-image">
                            <p class="category-display" id="bookCategoryDisplay">Fiction</p>
                            <p class="book-title-display">Book Title</p>
                            <div class="book-information">
                                <div class="bottom-book-information">
                                    <p class="book-text-gray-display">By <span class="display-information-value" id="bookAuthorDisplay">Book Author</span></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="record-display-container">
                        <p class="record-display-header">Books Catalog <span class="no_of_collection">Total no. of books: <?php echo mysqli_num_rows($booksAllCount) ?></span></p>
                        <?php while ($booksFetch = mysqli_fetch_assoc($booksRun)) { ?>
                            <div class="record-display-card">
                                <div class="record-display-details">
                                    <p class="record-display-book-title"><?php echo $booksFetch['book_title'] ?></p>
                                    <hr>
                                    <p class="record-display-book-author"><span>Author: </span><?php echo $booksFetch['book_author'] ?></p>
                                    <hr>
                                    <p class="record-display-book-category"><span>Category: </span><?php echo $booksFetch['book_category'] ?></p>
                                </div>
                                <div class="record-display-edit">
                                    <a href="update.php?id=<?php echo $booksFetch['book_id'] ?>" style="background-color: #1a9900ff;">Update</a>
                                    <a href="delete.php?id=<?php echo $booksFetch['book_id'] ?>&del=book" style="background-color: #cc0404ff;">Delete</a>
                                </div>
                            </div>
                        <?php } ?>
                    </div>`;
            mainBody.innerHTML = booksAddHtml;

            const bookTitleAdd = document.getElementById('bookTitleAdd');
            const bookTitleDisplay = document.querySelector('.book-title-display');

            const bookAuthorAdd = document.getElementById('bookAuthorAdd');
            const bookAuthorDisplay = document.getElementById('bookAuthorDisplay');

            const bookImageAdd = document.getElementById('bookImageAdd');
            const bookImageDisplay = document.getElementById('bookImageDisplay');

            const categorySelect = document.getElementById('categorySelect');
            const bookCategoryDisplay = document.getElementById('bookCategoryDisplay');

            bookTitleAdd.addEventListener('input', function(bookTitle) {
                bookTitleDisplay.innerHTML = bookTitle.target.value
            })
            bookAuthorAdd.addEventListener('input', function(bookAuthor) {
                bookAuthorDisplay.innerHTML = bookAuthor.target.value
            })
            bookImageAdd.addEventListener('input', function(bookImage) {
                bookImageDisplay.src = bookImage.target.value
            })
            categorySelect.addEventListener('input', function(bookCategory) {
                bookCategoryDisplay.innerHTML = bookCategory.target.value
            })
        }

        function membersAdd() {
            <?php if ($conn) {
                // ============ Select All Members ============
                $selectMembers = "SELECT * FROM `members` ORDER BY member_id DESC LIMIT 20;";
                $selectAllMembers = "SELECT member_id FROM `members`";
                $selectMembersRun = mysqli_query($conn, $selectMembers);
                $selectMembersCount = mysqli_query($conn, $selectAllMembers);
            } ?>
            mainBody.innerHTML = `<div class="books-add-items">
                        <form method="post" action="membersAdd.php" style="flex-direction: row; flex-wrap: wrap;">
                            <div class="group-of-addingbook-information" style="width: 300px;">
                                <label>Member Name:</label>
                                <input type="text" name="memberName" placeholder="Members name...." required>
                            </div>
                            <div class="group-of-addingbook-information" style="width: 300px;">
                                <label>Member Contact No.:</label>
                                <input type="tel" minlength="10" maxlength="11" name="memberContact" placeholder="Contact no...." required>
                            </div>
                            <div class="group-of-addingbook-information" style="width: 300px;">
                                <label>Member Home Address:</label>
                                <input type="text" name="memberAddress" placeholder="Member address...." required>
                            </div>
                            <div class="group-of-addingbook-information" style="width: 300px;">
                                <label>Membership Level:</label>
                                <select name="memberMembershipLevel" id="memberShipLevel" required>
                                    <option value="" hidden>Pick a Membership Level</option>
                                    <option value="Silver">Silver</option>
                                    <option value="Gold">Gold</option>
                                    <option value="Platinum">Platinum</option>
                                </select>
                            </div>
                            <div class="group-of-addingbook-information" style="width: 300px;">
                                <label>Months Of Fees Prepaid</label>
                                <input type="number" name="memberfeesprepaid" value="1" placeholder="Member Fees Prepaid...." required>
                            </div>
                            <button name="memberSubmitBtn">Submit</button>
                        </form>
                    </div>
                    <div class="record-display-container">
                        <p class="record-display-header">Members List <span class="no_of_collection">Total no. of members: <?php echo mysqli_num_rows($selectMembersCount) ?></span></p>
                        <?php while ($membersFetch = mysqli_fetch_assoc($selectMembersRun)) { ?>
                            <?php if ($membersFetch['membership_level'] == 1) {
                                $membershipLevel = "Silver";
                                $memberColor = "#bdc3c7";
                            } elseif ($membersFetch['membership_level'] == 2) {
                                $membershipLevel = "Gold";
                                $memberColor = "#f1c40f";
                            } elseif ($membersFetch['membership_level'] == 3) {
                                $membershipLevel = "Platinum";
                                $memberColor = "#da8bf9ff";
                            } ?>
                            <div class="record-display-card" style="color: <?php echo $memberColor ?>">
                                <div class="record-display-details">
                                    <p class="record-display-book-title"><?php echo $membersFetch['member_name'] ?></p>
                                    <hr>
                                    <p class="record-display-book-author"><span>Phone No.: </span><?php echo $membersFetch['member_phone_no'] ?></p>
                                    <hr>
                                    <p class="record-display-book-author"><span>PIN: </span><?php echo $membersFetch['member_pin'] ?></p>
                                    <hr>
                                    <p class="record-display-book-author"><span>Next Fees: </span><?php echo $membersFetch['fees_date'] ?></p>
                                    <hr>
                                    <p class="record-display-book-category"><span>Rank: </span><?php echo $membershipLevel ?></p>
                                </div>
                                <div class="record-display-edit">
                                    <a href="update.php?id=<?php echo $membersFetch['member_id'] ?>" style="background-color: #1a9900ff; color: white;">Edit</a>
                                    <a href="delete.php?id=<?php echo $membersFetch['member_id'] ?>&del=member" style="background-color: #b80303ff; color: white;">Delete</a>
                                </div>
                            </div>
                        <?php } ?>
                    </div>`;


        }

        function membersFine() {
            // 1. Get monthly rates from localStorage
            const monthlyRates = {
                'Silver': parseFloat(localStorage.getItem('silverFees')) || 0,
                'Gold': parseFloat(localStorage.getItem('goldFees')) || 0,
                'Platinum': parseFloat(localStorage.getItem('platinumFees')) || 0
            };

            let rowsHtml = "";
            let fineFound = false;

            <?php
            if ($conn) {
                $result = mysqli_query($conn, "SELECT * FROM `members` ORDER BY fees_date DESC");
                while ($m = mysqli_fetch_assoc($result)) {
                    $level = ($m['membership_level'] == 1) ? "Silver" : (($m['membership_level'] == 2) ? "Gold" : "Platinum");
            ?>
                        (function() {
                            const dueDate = new Date('<?php echo $m['fees_date']; ?>');
                            const today = new Date();

                            if (today > dueDate) {
                                const diffTime = Math.abs(today - dueDate);
                                const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));

                                // 2. Convert days to months (rounding down to only charge for full/started months)
                                // Use Math.ceil if you want to charge for a partial month immediately, 
                                // or Math.floor if they get a grace period until the full month is up.
                                const monthsOverdue = Math.ceil(diffDays / 30);

                                if (monthsOverdue > 0) {
                                    fineFound = true;
                                    const monthlyRate = monthlyRates['<?php echo $level; ?>'];
                                    const totalFine = monthsOverdue * monthlyRate;

                                    rowsHtml += `<tr>
                            <td><?php echo addslashes($m['member_name']); ?></td>
                            <td><?php echo $level; ?></td>
                            <td>${monthsOverdue} Month(s)</td>
                            <td>${totalFine} Rs</td>
                        </tr>`;
                                }
                            }
                        })();
            <?php
                }
            }
            ?>

            mainBody.innerHTML = `
        <div class="tableHeading">
            <h1>Members with Overdue Monthly Fees</h1>
            <p>Calculated based on <span>Monthly Rates</span> stored in your settings.</p>
        </div>
        <table>
            <thead>
                <tr>
                    <th>Member Name</th>
                    <th>Rank</th>
                    <th>Months Overdue</th>
                    <th>Total Fine</th>
                </tr>
            </thead>
            <tbody>
                ${fineFound ? rowsHtml : "<tr><td colspan='4' class='emptyTableMessage'>Congratulations! No overdue fees! 🎉</td></tr>"}
            </tbody>
        </table>`;
        }
        // function membersFine() {
        //     <?php
                //     if ($conn) {
                //         // ============ Member Fees ============
                //         $selectAllMemberFees = "SELECT * FROM `members` ORDER BY fees_date DESC";
                //         $selectAllMemberFeesRun = mysqli_query($conn, $selectAllMemberFees);
                //     }
                //     
                ?>
        //     mainBody.innerHTML = `<table>
        //                 <div class="tableHeading">
        //                     <h1>Members with Overdue Monthly Fees</h1>
        //                     <p>These members' next payment was due on or before the date shown. They are <span>BLOCKED</span> from issuing new books until payment is recorded.</p>
        //                 </div>
        //                 <thead>
        //                     <tr>
        //                         <th>Member Name</th>
        //                         <th>Rank</th>
        //                         <th>Days Of Overdue Fees</th>
        //                         <th>Total Fine</th>
        //                     </tr>
        //                 </thead>
        //                 <tbody>
        //                     <?php
                                //                     while ($selectAllMemberFeesDisplay = mysqli_fetch_assoc($selectAllMemberFeesRun)) {
                                //                         if ($selectAllMemberFeesDisplay['membership_level'] == 1) {
                                //                             $membershipLevelFees = "Silver";
                                //                             $finePerDay = 5; // e.g., $5 fine per overdue day
                                //                         } elseif ($selectAllMemberFeesDisplay['membership_level'] == 2) {
                                //                             $membershipLevelFees = "Gold";
                                //                             $finePerDay = 5; // e.g., $5 fine per overdue day
                                //                         } elseif ($selectAllMemberFeesDisplay['membership_level'] == 3) {
                                //                             $membershipLevelFees = "Platinum";
                                //                             $finePerDay = 5; // e.g., $5 fine per overdue day
                                //                         }
                                //                         // Assume the due date is retrieved from a database or other source
                                //                         $dueDateString = $selectAllMemberFeesDisplay['fees_date'];
                                //                         $fineAmount = 0; // Initialize fine variable

                                //                         // 1. Create DateTime objects for the due date and the current date
                                //                         $dueDate = new DateTime($dueDateString);
                                //                         $currentDate = new DateTime();

                                //                         // 2. Check if the current date is past the due date
                                //                         if ($currentDate > $dueDate) {
                                //                             // 3. Calculate the difference in days using the diff() method
                                //                             $interval = $dueDate->diff($currentDate);
                                //                             $daysOverdue = $interval->days; // The 'days' property gives the total days difference

                                //                             // 4. Check if the days overdue are more than a certain limit (e.g., 0 days)
                                //                             // If a grace period is desired, change '0' to the number of grace days.
                                //                             if ($daysOverdue > 0) {
                                //                                 // 5. Calculate the total fine and store it in the fine variable
                                //                                 $fineAmount = $daysOverdue * $finePerDay;
                                //                             }
                                //                         }

                                //                         if ($fineAmount > 0) {
                                //                             echo "const daysOverdue = $daysOverdue;
                                //                         const fineAmountDisplay = document.getElementById('fineAmountDisplay');
                                //                         const silverFineAmount = localStorage.getItem('silverFees');
                                //                         const goldFineAmount = localStorage.getItem('goldFees');
                                //                         const platinumFineAmount = localStorage.getItem('platinumFees');
                                //                         if($membershipLevelFees == 'Silver'){
                                //                         const fineAmount = silverFineAmount * daysOverdue;}
                                //                         else if($membershipLevelFees == 'Gold'){
                                //                         const fineAmount = goldFineAmount * daysOverdue;}
                                //                         else if($membershipLevelFees == 'Platinum'){
                                //                         const fineAmount = platinumFineAmount * daysOverdue;}
                                //                         fineAmountDisplay.innerHtml = fineAmount";
                                //                             echo "<tr><td>$selectAllMemberFeesDisplay[member_name]</td>
                                //                                 <td>$membershipLevelFees</td>
                                //                                 <td>$daysOverdue</td>
                                //                                 <td id='fineAmountDisplay'>" . $fineAmount . "rs</td></tr>";
                                //                         }
                                //                     }
                                //                     if (!$fineAmount) {
                                //                         echo "<tr id='emptyTableMessage'><td class='emptyTableMessage' colspan='4'><p>Congratulations! No overdue membership fees! 🎉</p></td></tr>";
                                //                     } 
                                ?>
        //                 </tbody>
        //             </table>`;
        // }

        function booksFine() {
            mainBody.innerHTML = "bookFine"
        }

        function booksHistory() {
            mainBody.innerHTML = "booksHistory"
        }

        function settings() {
            // 1. Set the HTML structure
            mainBody.innerHTML = `
        <div class="setting">
            <h1 class="settingHeading">Library Operation Set</h1>
            <div class="FineSet">
                <h3>Book Fine Management</h3>
                <form action="fineSet.php?setting=bookFine" method="post">
                    <label>Fine Amount:</label>
                    <input type="number" name="bookFine" id="bookFineValue" class="fineSetNumber"><label> /day</label>
                    <button class="fineSetButton">Update</button>
                </form>
            </div>
            <hr>
            <div class="membersFine">
                <h3>Member Fine Management</h3>
                <p class="memberFinePara">Set the monthly membership fees for each rank.</p>
                <form class="memberFormSetTag" action="fineSet.php?setting=memberFine" method="post">
                    <div>
                        <label>Silver Monthly Fine:</label>
                        <input type="number" name="silverFees" id="silverFeesValue" class="fineSetNumber"><label> Rs</label>
                    </div>
                    <div>
                        <label>Gold Monthly Fine:</label>
                        <input type="number" name="goldFees" id="goldFeesValue" class="fineSetNumber"><label> Rs</label>
                    </div>
                    <div>
                        <label>Platinum Monthly Fine:</label>
                        <input type="number" name="platinumFees" id="platinumFeesValue" class="fineSetNumber"><label> Rs</label>
                    </div>
                    <button name="memberFineSet" class="fineSetButton">Update</button>
                </form>
            </div>
        </div>`;

            // 2. Populate the values from localStorage immediately after the HTML is created
            // We don't use <script> tags here because we are already inside a JS function
            const bookFineInput = document.getElementById('bookFineValue');
            const silverInput = document.getElementById('silverFeesValue');
            const goldInput = document.getElementById('goldFeesValue');
            const platinumInput = document.getElementById('platinumFeesValue');

            if (bookFineInput) bookFineInput.value = localStorage.getItem('bookFine') || 0;
            if (silverInput) silverInput.value = localStorage.getItem('silverFees') || 0;
            if (goldInput) goldInput.value = localStorage.getItem('goldFees') || 0;
            if (platinumInput) platinumInput.value = localStorage.getItem('platinumFees') || 0;
        }
        // Run when the page first loads
        window.addEventListener('DOMContentLoaded', handleHash);

        // Run if the URL hash changes without a page refresh
        window.addEventListener('hashchange', handleHash);
    </script>
</body>

</html>