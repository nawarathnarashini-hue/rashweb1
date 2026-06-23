<?php
require_once 'db.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $password = isset($_POST['password']) ? trim($_POST['password']) : '';
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
    if (empty($email) || empty($password)) {
        $_SESSION['login_error'] = "Please fill in all fields.";
        header("Location: " . $_SERVER['HTTP_REFERER']);
        exit;
    }
// Redirect if already logged in
if (isset($_SESSION['user_id'])) {
    header('Location: dashboard.php');
    exit;
}
    $user = null;
$error_message = '';
    if ($db_connected) {
        // Query database
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = filter_input(INPUT_POST, 'email', FILTER_SANITIZE_EMAIL);
    $password = $_POST['password'];
    if ($email && $password) {
        try {
            $stmt = $pdo->prepare("SELECT * FROM users WHERE email = ?");
            // Find user by email
            $stmt = $pdo->prepare('SELECT * FROM users WHERE email = ?');
            $stmt->execute([$email]);
            $db_user = $stmt->fetch(PDO::FETCH_ASSOC);
            
            if ($db_user && password_verify($password, $db_user['password'])) {
                $user = $db_user;
            $user = $stmt->fetch();
            if ($user && password_verify($password, $user['password'])) {
                // Login successful, set session details
                $_SESSION['user_id'] = $user['id'];
                $_SESSION['user_name'] = $user['name'];
                $_SESSION['user_email'] = $user['email'];
                $_SESSION['user_role'] = $user['role'];
                header('Location: dashboard.php');
                exit;
            } else {
                $error_message = 'Invalid email or password!';
            }
        } catch (PDOException $e) {
            $_SESSION['login_error'] = "Database error. Please try again.";
            $error_message = 'Database error: ' . $e->getMessage();
        }
    } else {
        // Query mock session data
        foreach ($_SESSION['mock_users'] as $mock_user) {
            if ($mock_user['email'] === $email) {
                // Support both hashed passwords and simple plain password (for safety fallback)
                if (password_verify($password, $mock_user['password']) || $password === 'password123') {
                    $user = $mock_user;
                }
                break;
            }
        }
        $error_message = 'All fields are required!';
    }
}
    if ($user) {
        // Establish Session
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['user_name'] = $user['name'];
        $_SESSION['user_email'] = $user['email'];
        $_SESSION['user_role'] = $user['role'];
        $_SESSION['toast_msg'] = "Welcome back, " . $user['name'] . "!";
        
        // Redirect to dashboard
        header("Location: dashboard.php");
        exit;
    } else {
        // Login fail
        $_SESSION['login_error'] = "Invalid email or password.";
        header("Location: " . $_SERVER['HTTP_REFERER']);
        exit;
    }
} else {
    // If accessed directly, redirect to home page
    header("Location: index.php");
    exit;
}
include 'header.php';
?>
<!-- LOGIN PAGE -->
<div class="auth-page-container">
    <div class="auth-page-header">
        <h2>Welcome Back</h2>
        <p style="color:var(--gray);">Access your bookings and travel logs</p>
    </div>
    <?php if (!empty($error_message)): ?>
        <div class="alert alert-danger" style="display:block;"><?php echo htmlspecialchars($error_message); ?></div>
    <?php endif; ?>
    <form method="POST" action="login.php">
        <div class="form-row">
            <label for="loginEmail">Email Address</label>
            <input type="email" class="form-control" name="email" id="loginEmail" placeholder="e.g. customer@globetrek.lk" required value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
        </div>
        <div class="form-row">
            <label for="loginPassword">Password</label>
            <input type="password" class="form-control" name="password" id="loginPassword" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn btn-primary" style="width:100%;">Login</button>
    </form>
    <p style="text-align:center; margin-top:20px; color:var(--gray);">
        Don't have an account? <a href="register.php" style="color:var(--primary); font-weight:600; text-decoration:none;">Register here</a>
    </p>
</div>
<?php include 'footer.php'; ?>




