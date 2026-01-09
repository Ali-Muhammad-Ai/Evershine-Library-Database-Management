<?php

// Assume the due date is retrieved from a database or other source
$dueDateString = '2025-12-11';
$finePerDay = 10; // e.g., $5 fine per overdue day
$fineAmount = 0; // Initialize fine variable

// 1. Create DateTime objects for the due date and the current date
$dueDate = new DateTime($dueDateString);
$currentDate = new DateTime();

// 2. Check if the current date is past the due date
if ($currentDate > $dueDate) {
    // 3. Calculate the difference in days using the diff() method
    $interval = $dueDate->diff($currentDate);
    $daysOverdue = $interval->days; // The 'days' property gives the total days difference

    // 4. Check if the days overdue are more than a certain limit (e.g., 0 days)
    // If a grace period is desired, change '0' to the number of grace days.
    if ($daysOverdue > 0) {
        // 5. Calculate the total fine and store it in the fine variable
        $fineAmount = $daysOverdue * $finePerDay;
    }
}

// Display the results
echo "Due Date: " . $dueDate->format('Y-m-d') . "<br>";
echo "Current Date: " . $currentDate->format('Y-m-d') . "<br>";

if ($fineAmount > 0) {
    echo "Days Overdue: " . $daysOverdue . "<br>";
    echo "Total Fine: " . $fineAmount . "rs.<br>";
} else {
    echo "Status: On time, no fine.<br>";
}

?>
