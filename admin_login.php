<?php

if (isset($_POST['submitBtn'])) {
    session_start();
    $adminUser = $_POST['admin_user'];
    $adminEmail = $_POST['admin_email'];
    $adminPassword = $_POST['admin_password'];
    $select = "SELECT * FROM `library_admin` WHERE username = '$adminUser' AND email = '$adminEmail' AND
 password = '$adminPassword'";
    $host = "localhost";
    $user = "root";
    $password = "";
    $dbname = "library_user";
    $conn = mysqli_connect($host, $user, $password, $dbname);
    if ($conn) {
        $run = mysqli_query($conn, $select);
        if ($run) {
            if (mysqli_num_rows($run) == 1) {
                $_SESSION['adminUser'] = $adminUser;
                $_SESSION['adminEmail'] = $adminEmail;
                $_SESSION['adminPassword'] = $adminPassword;
                header("location: admin.php");
            } else {
                echo '<div class="errorCenter">
                <div class="incorrect-information">
                            <p><span class="weight">Incorrect!</span> Information Inserted, Please Check Again</p>
                        </div>
                        </div>';
            }
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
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
            -webkit-box-shadow: 0 0 0px 1000px #bfbfbfff inset !important;
            /* Optional: Change the text color to match your design */
            -webkit-text-fill-color: black !important;
            /* Optional: Add a transition delay to prevent a quick flash of the default color */
            transition: background-color 5000s ease-in-out 0s;
        }

        .inner-body {
            width: 100%;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #191c27ff;
        }

        .form_container {
            padding: 30px;
            border-radius: 20px;
            background-color: #dcdcdcff;
            display: flex;
            flex-direction: column;
            gap: 20px;
            justify-content: center;
            align-items: center;
        }

        .heading {
            font-family: 'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif;
        }

        .form_field {
            display: grid;
            grid-template-rows: auto auto;
            width: 100%;
            justify-content: center;
            align-items: center;
            position: relative;
            gap: 5px;
            font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;
        }

        .label {
            font-size: 1.2rem;
        }

        .input {
            padding: 10px;
            width: 40vw;
            font-size: 1rem;
            border-radius: 20px;
            border: none;
            background-color: #bfbfbfff;
            border: 1px solid #626262ff;
            transition: all 0.3s ease-in-out;
        }

        .input:focus {
            outline: none;
            border: 3px solid black;
        }

        .submitBtn {
            padding: 8px 16px;
            font-size: 1.2rem;
            color: white;
            border-radius: 20px;
            background-color: black;
            border: none;
            transition: all 0.2s ease-in-out;
        }

        .submitBtn:hover {
            transform: scale(1.1);
            cursor: pointer;
        }

        .errorCenter {
            display: flex;
            justify-content: center;
            align-items: center;
            width: 100%;
            height: max-content;
            position: relative;
        }

        .incorrect-information {
            position: absolute;
            top: -100%;
            color: white;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px;
            background-color: #ff3333;
            border-radius: 20px;
            display: flex;
            animation: errorPopUp 0.2s ease-in-out forwards;
        }

        @keyframes errorPopUp {
            0% {
                top: -10%;
            }

            70% {
                top: 35px;
            }

            100% {
                top: 20px;
            }
        }

        .weight {
            font-weight: 900;
        }
    </style>
</head>

<body>
    <div class="inner-body">
        <form class="form_container" method="post" enctype="multipart/form-data">
            <h1 class="heading">Admin Login Panel</h1>
            <div class="form_field">
                <label class="label">Username</label>
                <input class="input" name="admin_user" type="text" required>
            </div>
            <div class="form_field">
                <label class="label">Email</label>
                <input class="input" name="admin_email" type="text" required>
            </div>
            <div class="form_field">
                <label class="label">Password</label>
                <input class="input" name="admin_password" type="password" required>
            </div>
            <button class="submitBtn" name="submitBtn">Submit</button>

        </form>
    </div>
</body>

</html>