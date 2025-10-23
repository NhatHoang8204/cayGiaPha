<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Trang Chu</title>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
	<style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
            background-color: rgba(163, 163, 163, 0.246);
            border-bottom:1px solid black ;
        }
        .logo {
            font-size: 35px;
            font-weight: bold;
            color: #000000;
        }
        .user-menu {
            display: flex;
            align-items: center;
            gap: 10px;
            position: relative;
        }
        .user-menu span {
            color: #000000;
        }
        .menu {
            width: max-content;
        }
        .menu p {
            display: flex;
            /* width: 45px; */
            padding: 10px;
            font-size: 25px;
            gap: 10px;
            box-sizing: border-box;
            color: #000000;
        }
        .menu p span {
            transform: rotate(90deg);
            font-family: monospace;
        }
        .menu ul {
            position: absolute;
            width: 150px;
            background-color: rgba(163, 163, 163, 0.246);
            list-style: none;
            text-align: left;
            transition: all .3s;
            opacity: 0;
            visibility: hidden;
            right: 10%;
            border-radius: 5px 0 5px 5px;
            border: 1px solid #908c8c;
        }
       .menu  li a {
            display: flex;
            color: black;
            padding: 10px 0px 10px 20px;
            font-size: 20px;
            text-decoration: none;
            box-sizing: border-box;
            transition: all .3s;
        }
        .menu p:hover~ul,
        .menu  ul:hover {
            opacity: 1;
            visibility: visible;
        }
        .menu a:hover {
            background-color: rgba(0, 0, 0, 0.322);
            color: white;
        }
        .user-menu:hover .dropdown {
            display: block;
        }
        .container {
            width: 100%;
            height: 100%;
        }
        .name {
            display: flex;
            justify-content: center;
            font-size: 40px;
            color: #0d0000de;
            padding: 30px;
            background-color: rgb(255, 255, 255);
        }
        .noidung-menu a{
		 	color: black;
		 	
		 }
		  a{
		 	text-decoration: none;
		 }
        .navbar {
            display: flex;
            justify-content: space-between;
            border-radius: 5px;
            background-color: rgba(193, 174, 126, 0.413);
            width: 600px;
            list-style: none;
            gap: 0;
        }
        .navbar a {
            display: flex;
            justify-content: center;
            text-align: center;
            align-items: center;
            padding: 10px 20px;
            width: 150px;
        }
        .noidung-menu nav a:hover,
        .noidung-menu nav a.active {
            background-color:rgba(85, 84, 84, 0.189);
            color: white;
        }
        .noidung-r {
            background-color: rgba(89, 87, 87, 0.189);
            padding: 20px;
        }
        .cd {
            display: flex;
            justify-content: center;
        }
        .cards {
            display: flex;
            justify-content: space-evenly;
            width: 80%;
            gap: 100px;
        }
        .card {
            display: flex;
            justify-content: center;
            border: 1px solid black;
            padding: 10px;
            border-radius: 5px;
        }

        .card:hover {
            background-color: #9e95959a;

        }
        
        .card-logo {
            padding: 10px;
        }
        .card-logo i {
            font-size: 40px;
            color: #000000;
        }
        .card-nd {
            display: flex;
            flex-direction: column;
            padding: 10px;
        }
        .nd {
            display: flex;
            justify-content: center;
        }
        .ndd {
            margin-top: 20px;
            max-width: 80%;
            height: 100vh;
            background-color: #fcf7f7;
            border: none;
            border-top: 1px solid black;
            border-left: 1px solid black;
            border-right: 1px solid black;
            padding: 40px;
        }
    </style>
</head>
<body>
    <header>
    <%HttpSession Session = request.getSession(); %>
        <div class="logo">Family Tree</div>
        <div class="user-menu">
            <span>Welcome <%= Session.getAttribute("un")%></span>
            <!-- <i class="fa-solid fa-bars"></i> -->
            <div class="menu">
                <p><i class="fa fa-user"></i><span></span></p>
                <ul>
                    <li><a href="dangnhapController">Đổi tài khoản</a></li>
                    <li><a href="dangnhapController">Đăng xuất</a></li>
                </ul>
            </div>
        </div>
    </header>
    <div class="container">
        <div class="name">
            <h1>Gia tộc Nguyễn</h1>
        </div>
        <div class="noidung">
            <div class="noidung-menu">
                <nav class="navbar">
                    <li><a href="tcController" class="active">Trang chủ</a></li>
                    <li><a href="cayGiaPhaController">Cây gia phả</a></li>
                    <li><a href="suKienController">Sự kiện</a></li>
                    <li><a href="taiKhoanController">tài khoản</a></li>
                </nav>
            </div>
            <div class="noidung-r">
            <%
            	
				Integer SlTv = (Integer) Session.getAttribute("SlTv");
				Integer SlTh = (Integer) Session.getAttribute("SlTh");
				Integer SlTk = (Integer) Session.getAttribute("SlTk");
				Integer SlSk = (Integer) Session.getAttribute("SlSk");
				
				// nếu null thì gán mặc định = 0 để tránh lỗi
				if (SlTv == null) SlTv = 0;
				if (SlTh == null) SlTh = 0;
				if (SlTk == null) SlTk = 0;
				if (SlSk == null) SlSk = 0;
				%>

            
                <div class="cd">
                    <div class="cards">
                        <div class="card" role="button" onclick="window.location.href='cayGiaPhaController'">
                            <div class="card-logo"><i class="fa-solid fa-users"></i></div>
                            <div class="card-nd">
                                <h3><%=SlTv %></h3>
                                <p>thành viên</p>
                            </div>
                        </div>
                        <div class="card" onclick="window.location.href='suKienController'">
                            <div class="card-logo"><i class="fa-solid fa-calendar-check"></i></div>
                            <div class="card-nd">
                                <h3><%=SlSk %></h3>
                                <p>Sự kiện</p>
                            </div>
                        </div>
                        <div class="card" onclick="window.location.href='cayGiaPhaController'">
                            <div class="card-logo"><i class="fa-solid fa-layer-group"></i></div>
                            <div class="card-nd">
                                <h3><%=SlTh %></h3>
                                <p>Thế hệ</p>
                            </div>
                        </div>
                        <div class="card" onclick="window.location.href='taiKhoanController'">
                            <div class="card-logo"><i class="fa-solid fa-user-shield"></i></div>
                            <div class="card-nd">
                                <h3><%=SlTk %></h3>
                                <p>Tài Khoản</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="nd">
                    <div class="ndd">
                        <h4>Lịch sử dòng họ: </h4>
                        <p style="margin-top: 10;">Năm 1232, nhà Lý suy vong, Trần Thủ Độ đã bắt con cháu của dòng họ Lý chuyển sang họ Nguyễn.
                            Khi Hồ Quý Ly lật đổ nhà Trần, ông ta đã giết rất nhiều con cháu của dòng họ Trần. Vì thế
                            đến khi nhà Hồ sụp đổ, con cháu của họ Hồ vì sợ trả thù nên tất cả đã đổi sang họ Nguyễn.

                            Năm 1592, nhà Mạc suy tàn, con cháu của dòng họ Mạc cũng lại đổi họ sang Nguyễn. Khi triều
                            đại nhà Nguyễn nắm quyền năm 1802, một số con cháu của họ Trịnh cũng vì sợ trả thù nên lần
                            lượt đổi họ sang Nguyễn, số còn lại trốn lên Bắc sang Trung Quốc. Trong luật của triều đại
                            nhà Nguyễn, những người mang họ Nguyễn được hưởng nhiều đặc lợi, được triều đình ban thưởng,
                            và vì thế các tội nhân cũng theo đó đổi họ sang Nguyễn nhằm tránh bị bắt.
                        </p><br>
                        <h4>Thành tích</h4>
                        <p>- Nguyễn Bặc: Công thần khai quốc nhà Đinh
                            - Nguyễn Hiền: Trạng nguyên trẻ nhất trong lịch sử Việt Nam
                            - Nguyễn Trãi: Công thần khai quốc nhà Hậu Lê
                            - Nguyễn Xí: Công thần khai quốc nhà Hậu Lê
                            - Nguyễn Trực, Lưỡng quốc trạng nguyên
                            - Nguyễn Nghiêu Tư, Trạng nguyên Việt Nam
                            - Nguyễn Quang Bật, Trạng nguyên Việt Nam
                            - Nguyễn Giản Thanh, Trạng nguyên Việt Nam
                            - Nguyễn Đức Lượng, Trạng nguyên Việt Nam
                            - Nguyễn Thiến, Trạng nguyên Việt Nam
                            - Nguyễn Bỉnh Khiêm, Trạng nguyên Việt Nam
                            - Nguyễn Quyện, danh tướng nhà Mạc
                            - Nguyễn Hoàng, chúa Nguyễn đầu tiên
                            - Nguyễn Kỳ, Trạng nguyên Việt Nam
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
   
</body>
</html>