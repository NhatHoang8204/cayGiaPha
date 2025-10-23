<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký thành công</title>
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: rgb(163 163 163 / 57%);
            font-family: Arial, Helvetica, sans-serif;
        }

        .success-container {
            background-color: aliceblue;
            padding: 40px;
            border-radius: 10px;
            width: 420px;
            text-align: center;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        }

        h2 {
            color: rgb(193 174 126 / 73%);
            margin-bottom: 20px;
            font-size: 28px;
        }

        p {
            margin-bottom: 15px;
            font-size: 15px;
            color: #333;
        }

        input {
            width: 100%;
            padding: 10px;
            border: 1px solid #333;
            border-radius: 5px;
            margin-bottom: 20px;
            font-size: 16px;
            text-align: center;
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
        }

        button {
            border: none;
            padding: 10px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            transition: 0.3s;
        }

        .back-btn {
            background-color: #d1d1d1;
        }

        .back-btn:hover {
            background-color: #b5b5b5;
        }

        .send-btn {
            background-color: rgb(108 99 16 / 92%);
            color: white;
        }

        .send-btn:hover {
            background-color: rgb(61 57 16 / 92%);
        }
    </style>
</head>
<body>

    <div class="success-container">
        <h2>Đăng ký thành công</h2>
        <p>Vui lòng nhập số điện thoại admin dòng họ của bạn</p>
        <p>để gửi yêu cầu xem dòng họ.</p>

        <form action="guiyeucauController" method="post">
    <input type="text" name="sdt" placeholder="Nhập số điện thoại admin">
            <div class="btn-container">
                <button type="button" class="back-btn" onclick="window.location.href='dangnhap.jsp'">Quay lại</button>
                <button type="submit" class="send-btn">Gửi yêu cầu</button>
            </div>
        </form>
    </div>

</body>
</html>