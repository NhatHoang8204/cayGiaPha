<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <title>Dang Nhap</title>
    <style>
    	*{
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

body{
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background-color: rgb(163 163 163 / 57%);
}

.container{
	display: flex;
	gap: 200px;
}
h1{
	font-size: 70px;
	color: rgb(108 92 52 / 73%);
}
.title-container{
	padding: 50px;
	justify-content: center;
	align-items: center;
    /* text-align: center; */
	
}
.slogan{
    margin-top: 10px;
}
h5{
	font-size: 25px; 
	color: rgb(108 92 52 / 73%);
}
.login-container{
    background-color: aliceblue;
    padding: 30px;
    border-radius: 10px;
    width: 350px;
    text-align: center;
}

h2{
    color: #rgb(108 92 52 / 73%);
    margin-bottom: 30px;
}

.input-box{
    text-align: left;
    margin-bottom: 15px;
}
label{
    display: block;
    margin-bottom: 5px;
    font-size: 15px;
    color: #333;
}
input{
    width: 100%;
    padding: 10px;
    border: 1px solid #333;
    border-radius: 5px;
    font-size: 15px;
}
.log{
    display: flex;
    justify-content: center;
    padding: 20px;
}
.sig{
	padding: 10px;
}
button{
    border: none;
    padding: 10px 15px;
    border-radius: 6px;
    cursor:pointer;
    font-size: 15px;
    transition: 1s;
    width:100%;
}
#quen {
    background: transparent;
    color: rgba(71, 144, 246, 0.915);
}
#quen:hover{
    text-decoration: underline;
}
#log {
    background-color: rgb(108 92 52 / 73%);
    color: white;
}
#log:hover{
    background-color: rgb(24 20 11 / 89%);
    transform: scale(1.03);
}

    </style>
</head>
<body>
    <div class="container">
        <div class="title-container">
            <h1>Family Tree</h1>
            <div class="slogan">
                <h5>ket noi coi nguon</h5>
                <h5>giu gin the he mai sau</h5>
            </div>

        </div>
        <div class="login-container">
            <h2>Đăng nhập </h2>
            <form action="dangnhapController" class="login" method="post">
                <div class="input-box">
                    <label for="name">Tên đăng nhập: </label>
                    <input type="text" id="name" name="name" placeholder="nhập tên đăng nhập">
                </div>
                <div class="input-box">
                    <label for="pass">mật khẩu: </label>
                    <input type="password" id="pass" name="pass" placeholder="nhập mật khẩu">
                </div>
                <div class="log">

                    <button id="log" name="DN">Đăng nhập</button>

                </div>
                <hr style="height:3px; background-color: black;">
                <div class="sig">

                    Bạn chưa có tài khoản <a href="dangkyController">đăng ký </a>
                </div>
            </form>

        </div>
    </div>
</body>
</html>
