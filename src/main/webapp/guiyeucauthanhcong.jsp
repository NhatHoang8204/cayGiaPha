<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Gửi yêu cầu thành công</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: rgba(193, 174, 126, 0.413);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .box {
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 0 15px rgba(0,0,0,0.15);
            width: 420px;
            animation: fadeIn 0.4s ease;
        }
        h2 {
            color: #1b5e20;
            margin-bottom: 10px;
        }
        p {
            margin: 8px 0;
            font-size: 15px;
            color: #333;
        }
        .phone {
            color: #0d47a1;
            font-weight: bold;
        }
        button {
            margin-top: 20px;
            padding: 10px 25px;
            background-color: #6c6316;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
        }
        button:hover {
            background-color: #333208;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="box">
    <h2>🎉 Gửi yêu cầu thành công!</h2>

    <p>Đã gửi yêu cầu tham gia dòng họ tới số điện thoại:</p>
    <p class="phone">
        <%= request.getAttribute("sdt") != null ? request.getAttribute("sdt") : "Không xác định" %>
    </p>

    <p>Vui lòng đợi quản trị viên duyệt tài khoản để truy cập hệ thống gia phả.</p>

    <form action="dangnhapController" method="get">
        <button type="submit">⬅ Quay lại trang chủ</button>
    </form>
</div>

</body>
</html>