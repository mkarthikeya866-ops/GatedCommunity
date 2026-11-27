<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Login - SAS Gated Community</title>
  <style>
    /* ── Reset & Base ── */
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: Arial, sans-serif;
      background-color: #f0f2f5;
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
      padding: 20px;
    }

    /* ── Two-column layout ── */
    .wrap {
      display: flex;
      gap: 24px;
      width: 100%;
      max-width: 900px;
    }
    @media (max-width: 700px) {
      .wrap { flex-direction: column; }
      .panel { display: none; } /* hide image panel on small screens */
    }

    /* ── Left panel (branding + image) ── */
    .panel {
      flex: 1;
      background-color: #1a3c5e;
      border-radius: 8px;
      padding: 24px;
      color: #fff;
      display: flex;
      flex-direction: column;
    }
    .brand-title {
      font-size: 22px;
      font-weight: bold;
      margin-bottom: 6px;
    }
    .brand-sub {
      font-size: 13px;
      color: #b0c4de;
      margin-bottom: 20px;
    }
    .hero img {
      width: 100%;
      border-radius: 6px;
      object-fit: cover;
      max-height: 260px;
    }

    /* ── Right card (login form) ── */
    .card {
      flex: 1;
      background-color: #fff;
      border-radius: 8px;
      padding: 32px;
      border: 1px solid #dde1e7;
    }
    .card h2 {
      font-size: 22px;
      color: #1a3b5e;
      margin-bottom: 6px;
    }
    .card p {
      font-size: 13px;
      color: #666;
      margin-bottom: 20px;
    }

    /* ── Form elements ── */
    label {
      display: block;
      font-size: 13px;
      font-weight: bold;
      color: #333;
      margin-bottom: 5px;
    }
    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 10px 12px;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 14px;
      margin-bottom: 14px;
    }
    input:focus {
      border-color: #1a3c5e;
      outline: none;
    }

    /* ── Password field wrapper for Show/Hide button ── */
    .field { position: relative; }
    .field input { padding-right: 70px; margin-bottom: 14px; }
    .toggle {
      position: absolute;
      right: 10px;
      top: 11px;
      background: none;
      border: none;
      font-size: 13px;
      color: #1a3c5e;
      cursor: pointer;
    }

    /* ── Submit button ── */
    .btn {
      width: 100%;
      padding: 11px;
      background-color: #1a3c5e;
      color: #fff;
      border: none;
      border-radius: 5px;
      font-size: 15px;
      font-weight: bold;
      cursor: pointer;
      margin-top: 4px;
    }
    .btn:hover { background-color: #15324f; }

    /* ── Footer links ── */
    .foot {
      text-align: center;
      font-size: 13px;
      color: #666;
      margin-top: 14px;
    }
    .foot a { color: #1a3c5e; }
  </style>
</head>
<body>
  <div class="wrap">

    <!-- Left: branding and community image -->
    <div class="panel">
      <div class="brand-title">SAS Gated Community</div>
      <div class="brand-sub">Complaint Tracker — Secure access for Residents &amp; Admins</div>
      <div class="hero">
        <img src="images/SAS.jpg" alt="Community" />
      </div>
    </div>

    <!-- Right: login form -->
    <div class="card">
      <h2>Welcome Back</h2>
      <p>Sign in to continue to the Complaint Tracker.</p>

      <form action="login" method="post">

        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="Enter username" autocomplete="username">

        <label for="password">Password</label>
        <!-- Wrapper needed for the Show/Hide toggle button -->
        <div class="field">
          <input type="password" id="password" name="password" placeholder="Enter password" autocomplete="current-password">
          <button type="button" class="toggle" id="showBtn">Show</button>
        </div>

        <button class="btn" type="submit">Sign In</button>

        <div class="foot">
          Don't have an account? <a href="signup.jsp"><b>Sign Up</b></a>
        </div>
        <div class="foot" style="margin-top:8px; color:#aaa;">
          &copy; 2025 SAS Gated Community
        </div>

      </form>
    </div>

  </div>

  <script>
    // Toggle password visibility
    const passwordInput = document.getElementById('password');
    document.getElementById('showBtn').onclick = function() {
      const isHidden = passwordInput.type === 'password';
      passwordInput.type = isHidden ? 'text' : 'password';
      this.textContent = isHidden ? 'Hide' : 'Show';
    };
  </script>
</body>
</html>
