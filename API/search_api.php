<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");

$host = "localhost";
$db_name = "shop_yame";
$username = "root";
$password = "";

try {
    $pdo = new PDO("mysql:host=$host;dbname=$db_name;charset=utf8", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $keyword = isset($_GET['q']) ? trim($_GET['q']) : '';

    if ($keyword === '') {
        echo json_encode(["status" => "error", "message" => "Thiếu từ khóa"]);
        exit;
    }

    // 🔍 Tìm sản phẩm (theo tên sản phẩm HOẶC tên danh mục)
    $stmt = $pdo->prepare("
        SELECT sp.id, sp.name, sp.price, MIN(img.images) AS image
        FROM tb_sanpham sp
        LEFT JOIN tb_hinhanh img ON sp.id = img.id_product
        LEFT JOIN tb_cattagories c ON sp.id_cattagories = c.id
        WHERE sp.name LIKE :keyword OR c.name LIKE :keyword
        GROUP BY sp.id
        LIMIT 20
    ");
    $stmt->execute([":keyword" => "%$keyword%"]);
    $products = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // 🔍 Tìm gợi ý danh mục
    $stmtCat = $pdo->prepare("
        SELECT id, name 
        FROM tb_cattagories
        WHERE name LIKE :keyword
        LIMIT 5
    ");
    $stmtCat->execute([":keyword" => "%$keyword%"]);
    $categories = $stmtCat->fetchAll(PDO::FETCH_ASSOC);

    // Xử lý ảnh (thêm base URL)
    $imageBaseUrl = "http://localhost/PROJECT_REACJS/API/img/";
    foreach ($products as &$p) {
        if (!empty($p['image'])) {
            $p['image'] = $imageBaseUrl . $p['image'];
        }
    }

    echo json_encode([
        "status" => "success",
        "products" => $products,
        "categories" => $categories
    ]);
} catch (Exception $e) {
    echo json_encode(["status" => "error", "message" => $e->getMessage()]);
}
