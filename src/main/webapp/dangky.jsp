<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký</title>
    <style>
        body{
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: rgb(163 163 163 / 57%);
            font-family: Arial, Helvetica, sans-serif;
        }
        .register-container{
            background-color: aliceblue;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            text-align: center;
        }
        h1{
            color: rgb(108 92 52 / 73%);
            margin-bottom: 20px;
            font-size: 50px;
        }
        .input-box{
            text-align: left;
            margin-bottom: 15px;
        }
        label{
            display: block;
            margin-bottom: 5px;
        }
        input{
            width: 100%;
            padding: 10px;
            border: 1px solid #333;
            border-radius: 5px;
        }
        button{
            border: none;
            padding: 10px 15px;
            border-radius: 6px;
            cursor:pointer;
            font-size: 15px;
            transition: 0.5s;
            width:100%;
            background-color: rgb(108 99 16 / 92%);
            color: white;
        }
        button:hover{
            background-color: rgb(61 57 16 / 92%);
        }
        a{
            color: blue;
            text-decoration: none;
        }
        a:hover{
            text-decoration: underline;
        }
        .msg {
            color: red;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

    <div class="register-container">
        <h1>Đăng ký</h1>

        <% String tb = (String) request.getAttribute("thongbao");
           if (tb != null) { %>
           <p class="msg"><%= tb %></p>
        <% } %>

        <form action="dangkyController" method="post">
            <div class="input-box">
                <label for="phone">Số điện thoại:</label>
                <input type="text" id="phone" name="phone" placeholder="Nhập số điện thoại">
            </div>
            <div class="input-box">
                <label for="password">Mật khẩu:</label>
                <input type="password" id="password" name="password" placeholder="Nhập mật khẩu">
            </div>
            <div class="input-box">
                <label for="nlpass">Nhập lại mật khẩu:</label>
                <input type="password" id="nlpass" name="nlpass" placeholder="Nhập lại mật khẩu">
            </div>
            <button type="submit">Đăng ký</button>
        </form>

        <p>Đã có tài khoản? <a href="dangnhap.jsp">Đăng nhập</a></p>
    </div>

</body>
</html>