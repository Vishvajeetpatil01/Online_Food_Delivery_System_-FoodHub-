
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - FoodHub</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #ff6b6b 0%, #ffa06b 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
        }

        .register-container {
            display: grid;
            grid-template-columns: 400px 1fr;
            max-width: 950px;
            width: 100%;
            max-height: 95vh;
            background-color: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }

        /* Left Side - Branding */
        .brand-side {
            background: linear-gradient(135deg, #ff6b6b 0%, #ffa06b 100%);
            padding: 2rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            text-align: center;
        }

        .brand-logo {
            font-size: 3rem;
            margin-bottom: 0.8rem;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .brand-title {
            font-size: 1.8rem;
            font-weight: bold;
            margin-bottom: 0.8rem;
        }

        .brand-tagline {
            font-size: 0.9rem;
            opacity: 0.9;
            line-height: 1.5;
            margin-bottom: 1.5rem;
        }

        .brand-benefits {
            text-align: left;
            width: 100%;
            max-width: 100%;
        }

        .benefit-item {
            display: flex;
            align-items: flex-start;
            gap: 0.8rem;
            margin-bottom: 1rem;
        }

        .benefit-icon {
            font-size: 1.3rem;
            flex-shrink: 0;
        }

        .benefit-text h4 {
            font-size: 0.9rem;
            margin-bottom: 0.2rem;
        }

        .benefit-text p {
            font-size: 0.8rem;
            opacity: 0.9;
        }

        /* Right Side - Register Form */
        .form-side {
            padding: 2rem;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            max-height: 95vh;
            overflow-y: auto;
        }

        .form-side::-webkit-scrollbar {
            width: 6px;
        }

        .form-side::-webkit-scrollbar-thumb {
            background-color: #ff6b6b;
            border-radius: 3px;
        }

        .form-header {
            margin-bottom: 1.5rem;
        }

        .form-title {
            font-size: 1.6rem;
            color: #333;
            margin-bottom: 0.4rem;
        }

        .form-subtitle {
            color: #666;
            font-size: 0.9rem;
        }

        .register-form {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.8rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.4rem;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-label {
            font-weight: 600;
            color: #333;
            font-size: 0.85rem;
        }

        .required {
            color: #ff6b6b;
        }

        .form-input,
        .form-select,
        .form-textarea {
            padding: 0.7rem 0.9rem;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 0.9rem;
            transition: all 0.3s;
            outline: none;
            font-family: inherit;
        }

        .form-input:focus,
        .form-select:focus,
        .form-textarea:focus {
            border-color: #ff6b6b;
            background-color: #fffafa;
        }

        .form-input::placeholder,
        .form-textarea::placeholder {
            color: #999;
        }

        .form-textarea {
            min-height: 70px;
            resize: vertical;
        }

        .form-select {
            cursor: pointer;
            background-color: white;
        }

        .password-wrapper {
            position: relative;
        }

        .toggle-password {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
            font-size: 1.2rem;
            color: #666;
        }

        .password-strength {
            font-size: 0.85rem;
            margin-top: 0.3rem;
            display: none;
        }

        .password-strength.show {
            display: block;
        }

        .password-strength.weak {
            color: #ff6b6b;
        }

        .password-strength.medium {
            color: #ff9800;
        }

        .password-strength.strong {
            color: #4caf50;
        }

        .role-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0.8rem;
        }

        .role-option {
            position: relative;
        }

        .role-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }

        .role-card {
            padding: 0.8rem;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
        }

        .role-option input[type="radio"]:checked + .role-card {
            border-color: #ff6b6b;
            background-color: #fffafa;
        }

        .role-card:hover {
            border-color: #ff6b6b;
            background-color: #fffafa;
        }

        .role-icon {
            font-size: 1.8rem;
            margin-bottom: 0.4rem;
        }

        .role-name {
            font-weight: 600;
            color: #333;
            font-size: 0.9rem;
        }

        .terms-checkbox {
            display: flex;
            align-items: flex-start;
            gap: 0.7rem;
            margin-top: 0.5rem;
        }

        .terms-checkbox input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
            margin-top: 0.2rem;
            flex-shrink: 0;
        }

        .terms-text {
            color: #666;
            font-size: 0.9rem;
            line-height: 1.5;
        }

        .terms-link {
            color: #ff6b6b;
            text-decoration: none;
            font-weight: 600;
        }

        .terms-link:hover {
            text-decoration: underline;
        }

        .register-btn {
            padding: 0.9rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-top: 0.3rem;
        }

        .register-btn:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.4);
        }

        .register-btn:active {
            transform: translateY(0);
        }

        .register-btn:disabled {
            background-color: #ccc;
            cursor: not-allowed;
            transform: none;
        }

        .login-prompt {
            text-align: center;
            margin-top: 1rem;
            color: #666;
            font-size: 0.9rem;
        }

        .login-link {
            color: #ff6b6b;
            text-decoration: none;
            font-weight: 700;
            transition: color 0.3s;
        }

        .login-link:hover {
            color: #ff5252;
            text-decoration: underline;
        }

        .error-message {
            background-color: #fee;
            color: #c33;
            padding: 0.7rem;
            border-radius: 6px;
            font-size: 0.85rem;
            display: none;
            border-left: 4px solid #c33;
            margin-bottom: 0.8rem;
        }

        .error-message.show {
            display: block;
        }

        /* Responsive Design */
        @media (max-width: 900px) {
            .register-container {
                grid-template-columns: 1fr;
            }

            .brand-side {
                padding: 2rem;
            }

            .brand-logo {
                font-size: 3rem;
            }

            .brand-title {
                font-size: 2rem;
            }

            .brand-benefits {
                display: none;
            }

            .form-side {
                padding: 2rem;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .role-options {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <!-- Left Side - Branding -->
        <div class="brand-side">
            <div class="brand-logo">🍔</div>
            <h1 class="brand-title">Join FoodHub</h1>
            <p class="brand-tagline">Create an account and start ordering delicious food today!</p>
            
            <div class="brand-benefits">
                <div class="benefit-item">
                    <span class="benefit-icon">🎉</span>
                    <div class="benefit-text">
                        <h4>Welcome Offer</h4>
                        <p>Get 20% off on your first order</p>
                    </div>
                </div>
                <div class="benefit-item">
                    <span class="benefit-icon">⚡</span>
                    <div class="benefit-text">
                        <h4>Fast Delivery</h4>
                        <p>Get food delivered in 30 mins</p>
                    </div>
                </div>
                <div class="benefit-item">
                    <span class="benefit-icon">🏆</span>
                    <div class="benefit-text">
                        <h4>Rewards Program</h4>
                        <p>Earn points on every order</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Side - Register Form -->
        <div class="form-side">
            <div class="form-header">
                <h2 class="form-title">Create Account</h2>
                <p class="form-subtitle">Fill in your details to get started</p>
            </div>

            <div class="error-message" id="errorMessage">
                Please fix the errors and try again.
            </div>

            <form action="RegisterServlet" method="post" class="register-form" id="registerForm">
				<div class="form-row">
					<div class="form-group">
						<label class="form-label" for="username"> Username <span
							class="required">*</span>
						</label> <input type="text" id="username" name="username"
							class="form-input" placeholder="Enter username" required>
					</div>




					<div class="form-group">
						
						
						<a>     
						<label class="form-label" for="email"> Email Address <span class="required">*</span>
						</label> <input type="email" id="email" name="email" class="form-input"
							placeholder="Enter your email" onkeyup="checkEmail()" required>
						<span id="emailMsg" style="color: red; font-size: 14px;"></span>
						</a>
						
						

						<script>
						function checkEmail() {
    					let email = document.getElementById("email").value;

    if (email.trim().length === 0) {
        document.getElementById("emailMsg").innerHTML = "";
        return;
    }

    							let xhr = new XMLHttpRequest();
   								xhr.open("POST", "CheckEmailServlet", true);
								xhr.setRequestHeader("Content-type",
										"application/x-www-form-urlencoded");

								xhr.onload = function() {
									console.log(this.responseText);

									if (this.responseText.trim() === "exists") {
										document.getElementById("emailMsg").innerHTML = "⚠️ Already you have an account!";
									} else {
										document.getElementById("emailMsg").innerHTML = "";
									}
								};

								xhr.send("email=" + email);
							}
						</script>

					</div>
				</div>






				<div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="password">
                            Password <span class="required">*</span>
                        </label>
                        <div class="password-wrapper">
                            <input 
                                type="password" 
                                id="password"
                                name="password" 
                                class="form-input"
                                placeholder="Create password"
                                required
                                oninput="checkPasswordStrength()"
                            >
                            <button type="button" class="toggle-password" onclick="togglePassword('password')">
                                👁️
                            </button>
                        </div>
                        <div class="password-strength" id="passwordStrength"></div>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="confirmPassword">
                            Confirm Password <span class="required">*</span>
                        </label>
                        <div class="password-wrapper">
                            <input 
                                type="password" 
                                id="confirmPassword"
                                name="confirmPassword" 
                                class="form-input"
                                placeholder="Confirm password"
                                required
                            >
                            <button type="button" class="toggle-password" onclick="togglePassword('confirmPassword')">
                                👁️
                            </button>
                        </div>
                    </div>
                </div>

                <div class="form-group full-width">
                    <label class="form-label" for="address">
                        Address <span class="required">*</span>
                    </label>
                    <textarea 
                        id="address"
                        name="address" 
                        class="form-textarea"
                        placeholder="Enter your delivery address"
                        required
                    ></textarea>
                </div>

                <div class="form-group full-width">
                    <label class="form-label">
                        Select Role <span class="required">*</span>
                    </label>
                    <div class="role-options">
                        <label class="role-option">
                            <input type="radio" name="role" value="customer" required checked>
                            <div class="role-card">
                                <div class="role-icon">👤</div>
                                <div class="role-name">Customer</div>
                            </div>
                        </label>
                        <label class="role-option">
                            <input type="radio" name="role" value="restaurant" required>
                            <div class="role-card">
                                <div class="role-icon">🏪</div>
                                <div class="role-name">Restaurant Owner</div>
                            </div>
                        </label>
                    </div>
                </div>

                <div class="form-group full-width">
                    <label class="terms-checkbox">
                        <input type="checkbox" id="terms" required>
                        <span class="terms-text">
                            I agree to the <a href="#" class="terms-link">Terms & Conditions</a> 
                            and <a href="#" class="terms-link">Privacy Policy</a>
                        </span>
                    </label>
                </div>

                <button type="submit" class="register-btn">Create Account</button>
            </form>

            <p class="login-prompt">
                Already have an account? 
                <a href="login.html" class="login-link">Login</a>
            </p>
        </div>
    </div>

    <script>
        function togglePassword(fieldId) {
            const passwordInput = document.getElementById(fieldId);
            const toggleBtn = passwordInput.nextElementSibling;
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                toggleBtn.textContent = '🙈';
            } else {
                passwordInput.type = 'password';
                toggleBtn.textContent = '👁️';
            }
        }

        function checkPasswordStrength() {
            const password = document.getElementById('password').value;
            const strengthDiv = document.getElementById('passwordStrength');
            
            if (password.length === 0) {
                strengthDiv.classList.remove('show');
                return;
            }
            
            strengthDiv.classList.add('show');
            
            let strength = 0;
            if (password.length >= 8) strength++;
            if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
            if (password.match(/[0-9]/)) strength++;
            if (password.match(/[^a-zA-Z0-9]/)) strength++;
            
            strengthDiv.classList.remove('weak', 'medium', 'strong');
            
            if (strength <= 2) {
                strengthDiv.textContent = '⚠️ Weak password';
                strengthDiv.classList.add('weak');
            } else if (strength === 3) {
                strengthDiv.textContent = '✓ Medium password';
                strengthDiv.classList.add('medium');
            } else {
                strengthDiv.textContent = '✓ Strong password';
                strengthDiv.classList.add('strong');
            }
        }
        
       
        

        // Form validation on submit
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const terms = document.getElementById('terms').checked;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                document.getElementById('errorMessage').textContent = 'Passwords do not match!';
                document.getElementById('errorMessage').classList.add('show');
                document.getElementById('confirmPassword').focus();
                return false;
            }
            
            if (!terms) {
                e.preventDefault();
                document.getElementById('errorMessage').textContent = 'Please accept the Terms & Conditions';
                document.getElementById('errorMessage').classList.add('show');
                return false;
            }
            
            return true;
        });
        
        
        
        
        
     
    </script>
</body>
</html>