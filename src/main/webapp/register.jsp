<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - ShelfNet</title>
<style>
body {
    background-color: #f3e5ab;
    font-family: Georgia, serif;
    text-align: center;
    padding-top: 50px;
    margin: 0;
}
.register-card {
    background-color: #fff8dc;
    padding: 40px;
    border-radius: 15px;
    width: 400px;
    margin: auto;
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    text-align: left;
}
.register-card h2 {
    text-align: center;
    color: #3e2723;
    font-size: 28px;
    margin-bottom: 30px;
}
.register-card input, .register-card select, .register-card textarea {
    width: 100%;
    padding: 10px;
    margin: 5px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 16px;
}
.gender-group, .interests-group {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-top: 5px;
}
.gender-group label, .interests-group label {
    display: flex;
    align-items: center;
    font-size: 16px;
    cursor: pointer;
}
.register-card button {
    padding: 12px;
    width: 100%;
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
.register-card button:hover:enabled {
    background: linear-gradient(135deg, #deb887, #a0522d);
    color: #3e2723;
}
.register-card button:disabled {
    background: #d3d3d3;
    color: #777;
    cursor: not-allowed;
}
.error {
    color: red;
    font-size: 14px;
    margin-top: 3px;
    display: none;
}
</style>
</head>
<body>

<div class="register-card">
    <h2>Create Your ShelfNet Account</h2>
    <form id="registerForm" action="register" method="post" novalidate>

        <label>Name:</label>
        <input type="text" name="name" id="name" required placeholder="Min 6 chars, alphanumeric">
        <div id="nameError" class="error"></div>

        <label>Email:</label>
        <input type="email" name="email" id="email" required>
        <div id="emailError" class="error"></div>

        <label>Password:</label>
        <input type="password" name="password" id="password" required placeholder="8–15 chars, upper, lower, digit, special">
        <div id="passwordError" class="error"></div>

        <label>Gender:</label>
        <div class="gender-group" id="genderGroup">
            <label><input type="radio" name="gender" value="Male" required> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
            <label><input type="radio" name="gender" value="Other"> Other</label>
        </div>

        <br>
        <label>Interests:</label>
        <div class="interests-group" id="interestsGroup">
            <label><input type="checkbox" name="interests" value="Books"> Books</label>
            <label><input type="checkbox" name="interests" value="Novels"> Novels</label>
            <label><input type="checkbox" name="interests" value="Stories"> Stories</label>
        </div>
        <div id="interestsError" class="error"></div>

        <br>
        <label>Favorite Category:</label>
        <select name="category" id="category" required>
            <option value="">--Select Genre--</option>
            <option value="Fiction">Fiction</option>
            <option value="Mystery">Mystery/Thriller</option>
            <option value="Sci-Fi">Science Fiction</option>
            <option value="Fantasy">Fantasy</option>
            <option value="Romance">Romance</option>
            <option value="Historical Fiction">Historical Fiction</option>
            <option value="Biography">Biography/Autobiography</option>
            <option value="Self-Help">Self-Help</option>
            <option value="Science">Science/Technology</option>
            <option value="Travel">Travel/Adventure</option>
            <option value="Poetry">Poetry</option>
            <option value="Comics">Comics/Graphic Novels</option>
            <option value="Classic">Classic Literature</option>
        </select><br>

        <input type="hidden" name="TypeUser" value="User">

        <label>Address:</label><br>
        <textarea name="address" rows="4" cols="30" placeholder="Enter your address"></textarea><br><br>

        <button type="submit" id="registerBtn" disabled>Register</button>
    </form>
</div>

<script>
const fields = {
  name: false,
  email: false,
  password: false,
  gender: false,
  interests: false,
  category: false
};

const nameRegex = /^[A-Za-z0-9]{6,}$/;
const passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,15}$/;
const emailRegex = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;

const registerBtn = document.getElementById("registerBtn");

function checkAllValid() {
  registerBtn.disabled = !Object.values(fields).every(Boolean);
}

// Validate individual fields on blur (after typing)
document.getElementById("name").addEventListener("blur", e => {
  const value = e.target.value.trim();
  const error = document.getElementById("nameError");
  if (!nameRegex.test(value)) {
    error.textContent = "Name must be alphanumeric and at least 6 characters.";
    error.style.display = "block";
    fields.name = false;
  } else {
    error.style.display = "none";
    fields.name = true;
  }
  checkAllValid();
});

document.getElementById("email").addEventListener("blur", e => {
  const value = e.target.value.trim();
  const error = document.getElementById("emailError");
  if (!emailRegex.test(value)) {
    error.textContent = "Enter a valid email address.";
    error.style.display = "block";
    fields.email = false;
  } else {
    error.style.display = "none";
    fields.email = true;
  }
  checkAllValid();
});

document.getElementById("password").addEventListener("blur", e => {
  const value = e.target.value.trim();
  const error = document.getElementById("passwordError");
  if (!passwordRegex.test(value)) {
    error.textContent = "Password must be 8–15 chars, include upper, lower, number & special.";
    error.style.display = "block";
    fields.password = false;
  } else {
    error.style.display = "none";
    fields.password = true;
  }
  checkAllValid();
});

document.querySelectorAll("#genderGroup input").forEach(radio => {
  radio.addEventListener("change", () => {
    fields.gender = true;
    checkAllValid();
  });
});

document.querySelectorAll("#interestsGroup input").forEach(checkbox => {
  checkbox.addEventListener("change", () => {
    const checked = document.querySelectorAll("#interestsGroup input:checked").length > 0;
    const error = document.getElementById("interestsError");
    if (checked) {
      error.style.display = "none";
      fields.interests = true;
    } else {
      error.textContent = "Select at least one interest.";
      error.style.display = "block";
      fields.interests = false;
    }
    checkAllValid();
  });
});

document.getElementById("category").addEventListener("change", e => {
  fields.category = e.target.value !== "";
  checkAllValid();
});
</script>

</body>
</html>
