<?php

declare(strict_types=1);

header('Content-Type: text/plain; charset=utf-8');

echo 'PHP ' . PHP_VERSION . " is running\n";

try {
    $dsn = sprintf(
        'pgsql:host=%s;port=%s;dbname=%s',
        getenv('DB_HOST'),
        getenv('DB_PORT'),
        getenv('DB_NAME')
    );
    $pdo = new PDO($dsn, getenv('DB_USER'), getenv('DB_PASSWORD'));

    echo 'Connected to PostgreSQL ' . $pdo->query('SHOW server_version')->fetchColumn() . "\n";
} catch (PDOException $e) {
    http_response_code(500);
    error_log($e->getMessage());
    echo "Database connection failed, see: docker compose logs php\n";
}

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    
</body>
</html>