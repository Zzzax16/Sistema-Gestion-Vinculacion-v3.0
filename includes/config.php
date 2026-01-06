<?php
// Configuración general del proyecto
define('PROJECT_NAME', 'PROYECTOS DE VINCULACIÓN');
define('BASE_URL', '/'); // Cambiar según tu configuración
define('ADMIN_URL', BASE_URL . 'admin');
define('PUBLIC_URL', BASE_URL . '');

// Configuración de la base de datos
define('DB_HOST', '127.0.0.1');
define('DB_USER', 'root');        // Cambiar según tus credenciales
define('DB_PASS', 'PATO0905');            // Cambiar según tus credenciales
define('DB_NAME', 'db_proyectos_vinculacion');
define('DB_PORT', '3306');
// Configuración de sesión
define('SESSION_TIME', 3600); // Tiempo de sesión en segundos (1 hora)

// Configuración de carga de archivos
$base_path = dirname(dirname(__FILE__)); // Sube dos niveles desde includes/config.php
define('UPLOAD_PATH', $base_path . '/public_html/uploads/');
define('UPLOAD_URL', '/uploads/');
define('MAX_FILE_SIZE', 5242880); // 5MB en bytes
define('ALLOWED_EXTENSIONS', ['jpg', 'jpeg', 'png', 'gif', 'pdf']);

// Clave para hasheo adicional de contraseñas
define('HASH_KEY', 'proyectosVinculacion2025_SecretKey'); // Cambiar por una clave segura

/* Configuración de PHPMailer
 define('SMTP_HOST', 'smtp-relay-offshore-southamerica-east-v2.sendinblue.com');
define('SMTP_USER', '8ddb81003@smtp-brevo.com');
define('SMTP_PASS', '3jAqhXGVfknP7daF');
define('SMTP_PORT', 587); // Puerto SMTP para TLS
define('SMTP_SECURE', 'tls'); 
*/
define('SMTP_HOST', 'mail.vinculacionint.com');
define('SMTP_USER', 'info@vinculacionint.com');
define('SMTP_PASS', '9h.v!TN,3$A+');
define('SMTP_PORT', 465); // Puerto SMTP para TLS
define('SMTP_SECURE', 'ssl'); 
?>