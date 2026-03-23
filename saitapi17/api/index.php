<?php
//заголовки которые настраивают правила общения между сервером и клиентом чтобы apiработал безопастно и корректно
header('Content-Type: application/json; charset=utf-8');//тип содержимого ответа как json с кодировкой utf-8
header('Cache-Control: no-cache, no-store, must-revalidate');//отключает кэширование
header('Access-Control-Allow-Origin: *');//разрешает кросс-доменный доступ
header('Access-Control-Allow-Methods: GET, POST, OPTIONS, PUT, DELETE');//указывает какие методы будем использовать 
header('Access-Control-Allow-Headers: Content-Type');//указывает какие заголовки разрешены

// Обработка запроса
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit(0);
}
//получение данных
$method = $_SERVER['REQUEST_METHOD'];//извлекает из массива метод
// получение id из GET параметров
$id = isset($_GET['id']) ? (int)$_GET['id'] : null;//проверяет передан ли параметр id в url, если нет то присваевает null


// Чтение JSON из тела запроса для POST/PUT
$input_data = [];//массив
if ($method === 'POST' || $method === 'PUT') {//если метод
    $json = file_get_contents('php://input');//читает необработанные данные , отправленные коиентом(в php)
    $input_data = json_decode($json, true);// json_decode преобразование в массив
}


require_once '../config.php';
//переменные для ответа
$response = [];
$httpCode = 200;

try {//код который может вызвать ошибку
    switch ($method) {//начинаеться конструкция,где $method переменная 
        case 'GET'://блок кода ,которые выполняетьсмя если совпадает с выбранным
            //обработка GET запросов
            if ($id) {
                getProduct($pdo, $id);//если передан id вызаваеться функция
            } else {
                getProducts($pdo, $_GET);//если нет, вызываеться получение списка с фильтрацией get
            }
            break;
    
        case 'POST':
            createProduct($pdo, $input_data);//вызываеться функция для создания нового товара
            break;//заветршение блока
        
        case 'PUT':
            if ($id) {
                updateProduct($pdo, $id, $input_data);
            } else {
                $response = ['success' => false, 'message' => 'Product ID is not specified'];
                $httpCode = 400;
            }
            break;
            
        case 'DELETE':
            if ($id) {
                deleteProduct($pdo, $id);
            } else {
                $response = ['success' => false, 'message' => 'IProduct ID is not specified'];
                $httpCode = 400;
            }
            break;
            
        default: //блок который выполняеться если ни одно из значений не совпало с $method
            $response = ['success' => false, 'message' => 'Method is not supported'];//если метод не поддержиаеться
            $httpCode = 405;
    }
} catch (PDOException $e) {//при ошибке бд 
    $response = ['success' => false, 'message' => 'Server error: ' . $e->getMessage()];
    $httpCode = 500;
}

http_response_code($httpCode);//устанавливаеться ствтус
echo json_encode($response, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);//ответ кодируеться в JSON


function getProducts($pdo, $params) {//получает список товаров с фильтр
    global $response, $httpCode;//использование глобальных переменных
    
    $sort = $params['sort'] ?? ''; //параметр сортировки, пустая строка   
    $categoryID = $params['category'] ?? '';//ID категории по умолчанию пустая строка 
    
    $sql = "SELECT p.id, p.category_id, p.name, p.price, p.description, c.name as category_name 
            FROM products p 
            LEFT JOIN categories c ON p.category_id = c.id";//используеться для присоединения таблицы категорий
    
    $stmtParams = [];
    
    if (!empty($categoryID)) {//если ategoryID задан, 
        $sql .= " WHERE p.category_id = :category_id";//в запрос добавляеться условие 
        $stmtParams['category_id'] = $categoryID;//значение перемещаеться в ...
    }
    //добавление сортировки
    $allowedSort = ['price_asc', 'price_desc'];//если сорт входит в разрешенное значение 
    if (in_array($sort, $allowedSort)) {
        $direction = ($sort === 'price_asc') ? 'ASC' : 'DESC';//если сорт соответствует одному из разрешен знач
        $sql .= " ORDER BY p.price $direction";//то в запрос добав-тся с направлением сортировки
    }
    
    //подготавливаеться и выполняеться через PDO
    $stmt = $pdo->prepare($sql);//подготавливается запрос
    $stmt->execute($stmtParams);//выполняеться с передачей параметров 
    $productsRaw = $stmt->fetchAll();//сохранение результата в $productsRaw
    
    //обработка результатов
    if (empty($productsRaw)) {
        $response = ['success' => false, 'message' => 'Product not found'];
        $httpCode = 404;
    } else {
        $products = [];
        foreach ($productsRaw as $product) {//если товар найден,проходит по всем товарам
            $products[] = [//формируеться массив с отформатированными данными
                'id' => $product['id'],
                'category_id' => $product['category_id'],
                'category_name' => $product['category_name'] ?? 'No category',
                'name' => $product['name'],
                'price' => number_format($product['price'], 2, '.', ''),
                'description' => $product['description'] ?? 'No description'
            ];
        }
        $response = ['success' => true, 'products' => $products];
        $httpCode = 200;
    }
    //получение списка всех категорий 
    $stmtCat = $pdo->query("SELECT * FROM categories");
    $response['categories'] = $stmtCat->fetchAll();//результаты добавляются в ответ
    //fetch метод извлекает одну строку с данными отоваре и сохраняет в переменную 
}


//объявляеться функция
function getProduct($pdo, $id) {    
    global $response, $httpCode;//глобальные параметры
    //формируется запрос для выборки данных
    $stmt = $pdo->prepare("SELECT p.id, p.category_id, p.name, p.price, p.description, c.name as category_name 
                           FROM products p 
                           LEFT JOIN categories c ON p.category_id = c.id 
                           WHERE p.id = :id");// prepare метод подготавливает запрос к выполнению
    $stmt->execute(['id' => $id]);//передача значений отдельно через этот метод
    $product = $stmt->fetch();//fetch метод извлекает одну строку с данными отоваре и сохраняет в переменную product
    
    if ($product) {//если товар найден
        $response = ['success' => true,'data' => [//формируеться успешный ответ с ключом data, где содержаться детали товара
                'id' => $product['id'],
                'category_id' => $product['category_id'],
                'category_name' => $product['category_name'] ?? 'No category',
                'name' => $product['name'],
                'price' => number_format($product['price'], 2, '.', ''),
                'description' => $product['description'] ?? 'No description'
            ]
        ];
        $httpCode = 200;

    } else {//если товар не найден
        $response = ['success' => false, 'message' => 'Product not found'];//формируеться ответ с ошибкой
        $httpCode = 404;
    }
}


//объявление функци
function createProduct($pdo, $data) {//массив с данными нового товара  $data
    global $response, $httpCode;//использование глобальных переменных для формирования ответа
    
    // Проверка обязательных полей
    $requiredFields = ['name', 'price', 'category_id'];//объявление обязательных полей
    foreach ($requiredFields as $field) {//цикл который проверяет наличие каждого поля в массиве
        if (empty($data[$field])) {
            $response = ['success' => false, 'message' => "Field '$field' is required"];
            $httpCode = 400;
            return;
        }
    }
    
    // Подготовка данных
    $name = trim($data['name']);//обрезаються пробелыс помощью trim
    $price = $data['price'];
    $category_id = (int)$data['category_id'];//приводиться к целому числу
    $description = $data['description'] ?? '';//если отсутствует присваеваем пустую строку

    // Проверка существования категории
    $stmtCat = $pdo->prepare("SELECT id FROM categories WHERE id = :id");//проверяем существования кастегории с указанным id
    $stmtCat->execute(['id' => $category_id]);
    if (!$stmtCat->fetch()) {//если категория не найдена
        $response = ['success' => false, 'message' => 'No category'];
        $httpCode = 400;
        return;
    }
    
    // Вставка товара
    //формируеться sql запрос на вставку новой записи в бд
    $stmt = $pdo->prepare("INSERT INTO products (name, price, category_id, description) 
    VALUES (:name, :price, :category_id, :description)");//запрос выполняеться с передачей подготовленных данных через параметры
    $stmt->execute([
        'name' => $name,
        'price' => $price,
        'category_id' => $category_id,
        'description' => $description
    ]);
    
    $newId = $pdo->lastInsertId();//lastInsertId возвращает id только что добавленной записи
    
    //формирование ответа
    $response = [
        'success' => true,
        'message' => 'Product successfully created',
        'data' => [
            'id' => $newId,
            'name' => $name,
            'price' => number_format($price, 2, '.', ''),
            'category_id' => $category_id,
            'description' => $description
        ]
    ];
    $httpCode = 201;
}


//объявление функции
function updateProduct($pdo, $id, $data) {
    global $response, $httpCode;//глобальные парамтры
    
    //  Проверка существования товара
    $stmt = $pdo->prepare("SELECT id FROM products WHERE id = :id");//запрос для проверки существования товара с id
    $stmt->execute(['id' => $id]);
    if (!$stmt->fetch()) {//если товар не найден
        $response = ['success' => false, 'message' => 'Product not found'];//формируеться ответ с ошибкой
        $httpCode = 404;
        return;
    }
    
    //  Проверка обязательных полей
    $requiredFields = ['name', 'price', 'category_id'];//определены обязательные поля
    foreach ($requiredFields as $field) {//цикл проверяет наличие каждого поля в массиве
        if (empty($data[$field])) {//если поле отсутсвует или пустое формируеться ответ с ошибкой
            $response = ['success' => false, 'message' => "Field '$field' is required"];
            $httpCode = 400;
            return;
        }
    }
    
    // Подготовка данных
    $name = trim($data['name']);
    $price = $data['price'];
    $category_id = (int)
    $data['category_id'];
    $description = $data['description'] ?? '';
    
    // Проверка существования категории
    $stmtCat = $pdo->prepare("SELECT id FROM categories WHERE id = :id");//запрос для проверки существования товара с id
    $stmtCat->execute(['id' => $category_id]);//execute метод передающий параметр 
    if (!$stmtCat->fetch()) {//если категория не найдена 
        $response = ['success' => false, 'message' => 'No category'];//формируеться ответ с ошибкой
        $httpCode = 400;
        return;
    }
    
    //  Выполнение UPDATE запроса
    //формируеться запрос на обновление записи в таблице
    $stmt = $pdo->prepare("UPDATE products 
                           SET name = :name, price = :price, category_id = :category_id, description = :description 
                           WHERE id = :id");//запрос выполныеться с передачей подготовленных данных через параметры
                           //:price подготовленные запросы (защита)
                           //SETперечисляетполя для изменения и их новые значения :price
    $stmt->execute([
        'id' => $id,
        'name' => $name,
        'price' => $price,
        'category_id' => $category_id,
        'description' => $description
    ]);//execute метод передающий параметр
    
    //  Получение обновлённой записи
    //выполняеться запрос для получения обновленных данных товара с присоединением названия категории через LEFT JOIN
    $stmt = $pdo->prepare("SELECT p.id, p.category_id, p.name, p.price, p.description, c.name as category_name 
                           FROM products p 
                           LEFT JOIN categories c ON p.category_id = c.id 
                           WHERE p.id = :id");
    $stmt->execute(['id' => $id]);//execute метод передающий параметр id товара

    $product = $stmt->fetch();//результаты сохраняються 
    
    //формирование ответа
    $response = [
        'success' => true,
        'message' => 'Product successfully created',
        'data' => [
            'id' => $product['id'],'category_id' => $product['category_id'],
            'category_name' => $product['category_name'] ?? 'No category',
            'name' => $product['name'],
            'price' => number_format($product['price'], 2, '.', ''),
            'description' => $product['description'] ?? 'No description'
        ]
    ];
    $httpCode = 200;

}

//объявляеться функция
function deleteProduct($pdo, $id) {
    global $response, $httpCode;//глобальные парамтры
    
    //  Проверка существования товара
    $stmt = $pdo->prepare("SELECT id FROM products WHERE id = :id");//формируеться запрос для проверки сущ товара с указанным id
    $stmt->execute(['id' => $id]);//execute метод передающий параметр id товара
    if (!$stmt->fetch()) {// если товар не найден
        $response = ['success' => false, 'message' => 'Product not found'];
        $httpCode = 404;
        return;
    }
    
    //  Выполнение DELETE запроса
    $stmt = $pdo->prepare("DELETE FROM products WHERE id = :id");//если товар найден готовиться запрос на удаление записи в таблице
    $stmt->execute(['id' => $id]);
    
    //  Статус 204 No Content
    $httpCode = 204;
}
?>
