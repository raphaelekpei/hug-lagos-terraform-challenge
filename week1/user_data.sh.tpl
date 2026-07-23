#!/bin/bash
set -e

apt-get update -y
apt-get install -y nginx

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>${full_name} - HUG Terraform Challenge</title>
  <style>
    body {
      font-family: Arial, Helvetica, sans-serif;
      background-color: #232f3e;
      color: #ffffff;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      height: 100vh;
      margin: 0;
      text-align: center;
    }
    h1 {
      font-size: 2.5rem;
      margin-bottom: 0.5rem;
      color: #ff9900;
    }
    h2 {
      font-size: 1.5rem;
      font-weight: normal;
    }
  </style>
</head>
<body>
  <h1>${full_name}</h1>
  <h2>HUG Lagos/Ibadan Terraform Challenge</h2>
</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx
