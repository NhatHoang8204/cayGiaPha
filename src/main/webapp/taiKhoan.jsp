<%@page import="bean.taiKhoan"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="bean.suKien"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Tài khoản</title>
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
            height: 100vh;
            display: flex;
            justify-content: center;
        }
        
        .nd {
            display: flex;
            width: 100%;
            gap: 5px;
        }
        .sukien{
        	width: 100%;
        	height: 100%;
        }
        .sukien-title{
        	display: flex;
        	justify-content: space-between;
        	background-color: rgba(193, 174, 126, 0.413);
        	width: 100%;
        	align-items: center;
        	padding: 2px 3px 2px 10px;
        	border-radius: 5px 5px 0 0;
        	height: 45px;
        }
        .sukien-title h2{
        	font-size: 27px;
        }
        
        .sukien-search{
        	display: flex;
        	justify-content: center;
        	gap: 5px;
        	height: 100%;
        	align-items: center;
        }
        .search-box{
		 	height: 30px;
		 	display: flex;
		 	justify-content: center;
		 	gap: 20px;
		 }
		 .search{
		 	width: 34px;
		 	height: 34px;
		 	display: flex;
		 	justify-content: center;
		 }
		input[type="text"] {
		    padding: 8px;
		    width: 150px;
		    height: 25px;
		    border: 1px solid #ccc;
		    border-radius: 5px;
		    font-size: 16px;
		}

		 .search-icon {
		    display: inline-block;
		    padding: 8px;
		    color: #333;
		    
		    text-decoration: none;
		}
		
		.search-icon:hover {
		    color: black;
		}
        
         
		  .sukien-noidung {
		    width: 100%;
		    height: 89%;
		    background: #fff;
		    border-radius:0 0 10px 10px;
		    box-shadow: 0 4px 10px #a9a79a;
		    overflow: hidden;
		  }
		
		  /* Khung chứa bảng có thanh cuộn riêng */
		  .table-wrapper {
		    height: auto;   /* Chiều cao vùng hiển thị bảng */
		    overflow-y: auto;    /* Cho phép lăn dọc */
		    overflow-x: hidden;
		  }
		
		  #noidung {
		    width: 100%;
		    border-collapse: collapse;
		  }
		
		  #noidung thead {
		    background: rgba(193, 174, 126, 0.413);
		    color: black;
		    position: sticky;
		    top: 0;             /* Giữ tiêu đề cố định khi cuộn */
		    z-index: 10;
		    border-top: 1px solid black;
		  }
		
		  #noidung th, #noidung td {
		    padding: 12px 16px;
		    text-align: left;
		    border-bottom: 1px solid #ddd;
		  }
		
		  #noidung tbody tr:hover {
		    background: #f1f5ff;
		    transition: 0.2s;
		  }
		
		  #noidung tbody tr:nth-child(even) {
		    background: #f9f9f9;
		  }
		
		  #noidung a {
		    color: #1a73e8;
		    text-decoration: none;
		    font-weight: bold;
		  }
		  a{
		  	text-decoration: none;
		  }
		  #noidung a:hover {
		    text-decoration: underline;
		  }
		
		  #noidung th:nth-child(3), #noidung td:nth-child(3) {
		    text-align: center;
		    width: 150px;
		  }
		
		  #noidung th:nth-child(1), #noidung td:nth-child(1) {
		    text-align: center;
		    width: 80px;
		  }
		 
    </style>
</head>
<body>
    <header>
    <%HttpSession Session = request.getSession();%>
        <div class="logo">Family Tree</div>
        <div class="user-menu">
            <span>Welcome <%=Session.getAttribute("un") %></span>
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
                    <li><a href="tcController" >Trang chủ</a></li>
                    <li><a href="cayGiaPhaController">Cây gia phả</a></li>
                    <li><a href="suKienController" >Sự kiện</a></li>
                    <li><a href="taiKhoanController" class="active">tài khoản</a></li>
                </nav>
            </div>
            <div class="noidung-r">
  
                
                <div class="nd">
                    <div class=sukien>
                    	<div class="sukien-title">
                    		<h2>Danh  sách tài khoản</h2>
                    		<div class="sukien-search">
							    <input type="text" id="name" name="name" placeholder="tìm kiếm" />
							    <div class="sk-search">
									<a href="thongTinChiTiet.jsp" class="search-icon">
									    <i class="fa-solid fa-magnifying-glass"></i>
									</a>								
								</div>
							</div>
                    	</div>
                    	<div class="sukien-noidung">
						  <div class="table-wrapper">
						    <table id="noidung">
						      <thead>
						        <tr>
						          <th>maTK</th><th>Số điện thoại</th><th>mật khẩu</th><th>Vai trò</th><th>Quyền thay đổi</th><th>Trạng thái</th><th></th>
						        </tr>
						      </thead>
						      <tbody>
						        <% 
						          ArrayList<taiKhoan> ds = (ArrayList<taiKhoan>)Session.getAttribute("DsTk");
						          if(ds != null){
						            for(taiKhoan s : ds){	
						        %>
						        <tr>
						          <td><%=s.getMa() %></td>
						          <td><%=s.getSdt()%></td>
						          <td><%=s.getMk()%></td>
						          <td><%=s.getVaiTro()?"admin":"user"%></td>
						          <td><%=s.getQuyen()?"có":"không" %></td>
						          <td><%=s.getTrangThai()?"đã duyệt":"<a href='#'>Duyệt</a>" %></td>
						          <td><a href="#">xem</a></td>
						        </tr>
						        <% 
						            } 
						          } 
						        %>
						      </tbody>
						    </table>
						  </div>
						</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</script>
</body>
</html>