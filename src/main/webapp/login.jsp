<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - ShelfNet</title>
<style>
    body {
        margin: 0;
        font-family: Georgia, serif;
        background-color: #f3e5ab;
    }
    .main-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }
    .login-card {
        background-color: #fff8dc;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        width: 350px;
        text-align: center;
    }
    .login-card h2 {
        margin-bottom: 30px;
        color: #3e2723;
        font-size: 28px;
        font-weight: bold;
    }
    .login-card input {
        width: 90%;
        padding: 12px;
        margin: 10px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 16px;
    }
    .login-card input.error {
        border-color: #e74c3c;
        background-color: #fdecea;
    }
    .error-text {
        color: #e74c3c;
        font-size: 13px;
        text-align: left;
        margin: -5px 0 8px 5%;
        display: none;
    }
    .login-card button {
        width: 95%;
        padding: 12px;
        margin-top: 15px;
        border: none;
        border-radius: 8px;
        font-size: 18px;
        font-weight: bold;
        background: linear-gradient(135deg, #a0522d, #deb887);
        color: #fff8dc;
        cursor: pointer;
        transition: 0.3s;
    }
    .login-card button:disabled {
        background: #c8bfa7;
        cursor: not-allowed;
    }
    .login-card button:hover:enabled {
        background: linear-gradient(135deg, #deb887, #a0522d);
        color: #3e2723;
        transform: scale(1.05);
    }
    .error-msg, .msg {
        color: #fff;
        padding: 10px 15px;
        margin: 10px 0;
        border-radius: 8px;
        font-weight: bold;
        text-align: center;
    }
    .error-msg { background-color: #e74c3c; }
    .msg { background-color: #2ecc71; }
</style>
</head>
<body>
<%@ include file="header.jsp" %>

<div class="main-container">
    <div class="login-card">
        <h2>Login</h2>

        <% 
            String err = (String) session.getAttribute("err");
            String msg = (String) session.getAttribute("msg");

            if(err != null){ 
        %>
            <div class="error-msg"><%= err %></div>
        <%
                session.removeAttribute("err"); 
            }

            if(msg != null){
        %>
            <div class="msg"><%= msg %></div>
        <%
                session.removeAttribute("msg");
            }
        %>

        <form id="loginForm" action="loginvalidate.jsp" method="post" novalidate>
            <input type="text" id="email" name="email" placeholder="Enter Email" required>
            <div id="emailError" class="error-text">Please enter a valid email address.</div>

            <input type="password" id="pwd" name="pwd" placeholder="Enter Password" required>
            <div id="pwdError" class="error-text">Password must be at least 6 characters long.</div>

            <button type="submit" id="loginBtn" disabled>Login</button>
        </form>
    </div>
</div>

<script>
const emailInput = document.getElementById('email');
const pwdInput = document.getElementById('pwd');
const emailError = document.getElementById('emailError');
const pwdError = document.getElementById('pwdError');
const loginBtn = document.getElementById('loginBtn');

// Email validation regex
function validateEmail(email) {
  return /^[\w.-]+@[\w-]+\.[A-Za-z]{2,}$/.test(email);
}

// Enable/disable button
function updateButtonState() {
  const emailVal = emailInput.value.trim();
  const pwdVal = pwdInput.value.trim();

  const isEmailValid = validateEmail(emailVal);
  const isPwdValid = pwdVal.length >= 6;

  loginBtn.disabled = !(isEmailValid && isPwdValid);
}

// Show error messages on blur
emailInput.addEventListener('blur', () => {
  const emailVal = emailInput.value.trim();
  if (!validateEmail(emailVal) && emailVal.length > 0) {
    emailInput.classList.add('error');
    emailError.style.display = 'block';
  } else {
    emailInput.classList.remove('error');
    emailError.style.display = 'none';
  }
  updateButtonState();
});

pwdInput.addEventListener('blur', () => {
  const pwdVal = pwdInput.value.trim();
  if (pwdVal.length < 6 && pwdVal.length > 0) {
    pwdInput.classList.add('error');
    pwdError.style.display = 'block';
  } else {
    pwdInput.classList.remove('error');
    pwdError.style.display = 'none';
  }
  updateButtonState();
});

// Real-time button enable
emailInput.addEventListener('input', updateButtonState);
pwdInput.addEventListener('input', updateButtonState);
</script>

</body>
</html>
