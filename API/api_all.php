<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");

// ====== Cấu hình kết nối DB ======
$host = "localhost";
$db_name = "shop_yame"; 
$username = "root";
$password = "";

// ====== Kết nối PDO ======
try {
    $pdo = new PDO("mysql:host=$host;dbname=$db_name;charset=utf8", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode([
        "status" => "error",
        "message" => "Kết nối thất bại: " . $e->getMessage()
    ]);
    exit();
}

/**
 * Hàm lấy tất cả dữ liệu từ 1 bảng
 */
function getAll($pdo, $table) {
    $stmt = $pdo->query("SELECT * FROM $table");
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

// ====== Lấy dữ liệu từ các bảng ======
$response = [
    "sanpham"      => getAll($pdo, "tb_sanpham"),
    "cattagories"  => getAll($pdo, "tb_cattagories"),
    "hinhanh"      => getAll($pdo, "tb_hinhanh"),
    "mausac"       => getAll($pdo, "tb_mausac"),
    "size"         => getAll($pdo, "tb_size"),
    "voucher"      => getAll($pdo, "tb_voucher"),
    "order"        => getAll($pdo, "tb_order"),
    "order_items"  => getAll($pdo, "tb_order_items"),
    "user"         => getAll($pdo, "tb_user"),
    "role"         => getAll($pdo, "tb_role"),
    "user_role"    => getAll($pdo, "tb_user_role"),
];

// ====== Xử lý đường dẫn ảnh ======
$imageBaseUrl = "http://localhost/Project_reacjs/API/img/"; // URL dẫn tới thư mục ảnh
foreach ($response['hinhanh'] as &$img) {
    if (!empty($img['images'])) {
        $img['images'] = $imageBaseUrl . trim($img['images']);
    }
}
// ====== Xuất dữ liệu ra JSON ======
echo json_encode([
    "status" => "success",
    "data" => $response
], JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
