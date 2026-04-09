<?php
// બધી એરર બંધ કરો જેથી JSON બગડે નહીં
error_reporting(0);
ini_set('display_errors', 0);

include 'db.php';

// આ લાઈન બ્રાઉઝરને કહેશે કે ડેટા JSON ફોર્મેટમાં છે
header('Content-Type: application/json');

// વધારાનું લખાણ ક્લીન કરવા માટે
ob_clean();

if (isset($_POST['product_id'])) {
    $p_id = $_POST['product_id'];
    $ip = $_SERVER['REMOTE_ADDR'];

    // ડેટાબેઝ ઓપરેશન
    $check = mysqli_query($conn, "SELECT * FROM wishlist WHERE product_id = '$p_id' AND ip_address = '$ip'");

    if(mysqli_num_rows($check) > 0) {
        mysqli_query($conn, "DELETE FROM wishlist WHERE product_id = '$p_id' AND ip_address = '$ip'");
        $status = 'removed';
    } else {
        mysqli_query($conn, "INSERT INTO wishlist (product_id, ip_address) VALUES ('$p_id', '$ip')");
        $status = 'added';
    }

    // લેટેસ્ટ કાઉન્ટ મેળવો
    $count_res = mysqli_query($conn, "SELECT id FROM wishlist WHERE ip_address = '$ip'");
    $total_count = mysqli_num_rows($count_res);

    // ફાઈનલ આઉટપુટ
    echo json_encode([
        'status' => $status, 
        'count' => (int)$total_count
    ]);
} else {
    echo json_encode(['status' => 'error', 'message' => 'No ID']);
}
exit; // ફાઈલ અહીં જ પૂરી કરો
?>