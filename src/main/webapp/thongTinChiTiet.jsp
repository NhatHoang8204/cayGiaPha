<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="dao.DataGiaPha"%>
<%@page import="dao.DataThanhVien"%>
<%@page import="bean.thanhVien"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
	<meta charset="UTF-8">
	<title>Cây Gia Phả</title>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	
	<style>
	* {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }
		body {
		    font-family: 'Segoe UI', sans-serif;
		    background: #f9f9f9;
		    text-align: center;
		    margin: 0;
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
		     text-decoration: none;
		 }
		 a{
		 	text-decoration: none;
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
		 }
		 .name {
		     display: flex;
		     justify-content: center;
		     font-size: 40px;
		     color: #0d0000de;
		     padding: 30px;
		     background-color: rgb(255, 255, 255);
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
		     overflow-x: auto; /* thêm scroll ngang */
		 }
		 .noidung-menu a{
		 	color: black;
		 }
		 .noidung-menu nav a:hover,
		 .noidung-menu nav a.active {
		     background-color:rgba(85, 84, 84, 0.189);
		     color: white;
		 }
		 .noidung-r {
		    background-color: rgba(89, 87, 87, 0.189);
		    padding: 20px 20px 0 20px;       /* bạn có thể chỉnh cao phù hợp */
		    border: 1px solid #ccc;
		    height: 473px;
		 }
		 .tit{
		 	display: flex;
		 	justify-content: space-between;
		 	padding: 0px 40px;
		 }
		 .tit-st{
		 	display: flex;
		 	justify-content: center;
		 	align-items: center;
		 	gap: 30px;
		 } 
		 
		 .back a{
		 	text-decoration: none;
		 	font-size: 25px;
		 	color: black;
		 }
		 .tit-en{
		 	display: flex;
		 	justify-content: center;
		 	align-items: center;
		 	gap: 30px;
		 }
		 .search a{
		 	text-decoration: none;
		 	font-size: 20px;
		 	color: black;
		 }
		 
		input[type="text"] {
		    padding: 8px;
		    width: 150px;
		    height: 25px;
		    border: 1px solid #ccc;
		    border-radius: 5px;
		    font-size: 16px;
		}
				  
		  .contai {
		    display: flex;
		    width: 100%;
		    padding: 20px 100px;
		    gap: 5%;
		  }
		
		  .left {
		  	display: block;
		  	padding: 20px;
		  	width: 30%;
		    text-align: center;
		  }
		  .right{
		  	width: 65%;
		  }
		  .left img {
		    width: 180px;
		    height: 180px;
		    object-fit: cover;
		    border: 1px solid #ccc;
		  }
		  .left input {
		    width: 200px;
		    margin: 5px 0;
		    padding: 5px;
		  }
		  .left button {
		    width: 100px;
		    margin: 5px 2px;
		    padding: 5px;
		    cursor: pointer;
		  }
		  .right label {
		    width: 100px;
		    margin-top: 20px;
		    text-align: left;
		  }
		  .right label, .rigth input{
		  	display: inline-block;
		  }
		  .right input, .right select, .right textarea {
		    width: 180px;
		    height: 30px;
		    margin-bottom: 10px;
		    padding: 5px;
		  }
		  .right textarea {
		    width: 100%;
		    height: 100px;
		  }
		  .tta{
		  	display: flex;
		  	justify-content: space-between;
		  	gap:5px;
		  }
		  .ttb {
		  	display: flex;
		  	width: 100%;	
		  	align-items: center;
		  	justify-content: space-between;
		  }
		  .ttb input {
			width: 85%;	
			}
			.ttc label{
				text-align: left;
				width: 100%;
			}
	</style>
</head>
<body>
	<header>
	<%HttpSession Session = request.getSession(); %>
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
                    <li><a href="cayGiaPhaController" class="active">Cây gia phả</a></li>
                    <li><a href="suKienController">Sự kiện</a></li>
                    <li><a href="taiKhoanController">tài khoản</a></li>
                </nav>
            </div>
            <div class="noidung-r">
				<div class="tit">
					<div class="tit-st">
						<div class="back">
							<a href="cayGiaPhaController"><i class="fa-solid fa-arrow-left"></i></a>
						</div>
						<h2>Thông tin Chi tiết</h2>					
					</div>
					<div class="tit-en">
						<input type="text" id="name" placeholder="tìm kiếm" autocomplete="username"/>
					    <div class="search">
							<a href="thongTinChiTiet.jsp">
							    <i class="fa-solid fa-magnifying-glass"></i>
							</a>								
						</div>
					</div>
				</div>	
				<%
					thanhVien a = (thanhVien)request.getAttribute("tv");
				%>
				<div class="chitiet">
					<form method="post">
					  <div class="contai">
					    <!-- Left column: avatar + name + ID + buttons -->
					    <div class="left">
					      <img src="<%=a.getAnh() %>" alt="Avatar"><br><br>
					      <input type="text" id="ten" name="ten" value="<%=a.getHoTen() %>"><br>
					      <%=a.getCccd() %> <br><br>
					      
					      <input type="hidden" name="idTV" value="<%=a.getCccd()%>">
					      
					      <button type="submit" formaction="suaController?d=sua&c=<%=a.getCccd() %>" name="luu">Lưu</button>
					      <button type="submit" formaction="suaController?" name="xoa">Xóa TV</button>
					      <br>
					      <button type="submit" formaction="themThanhVien.jsp?d=vc&cc=<%=a.getCccd() %>" name="them">Thêm V/C</button>
					      <button type="submit" formaction="themThanhVien.jsp?cc=<%=a.getCccd() %>" name="them">Thêm Con</button>
					    </div>
					
					    <div class="right">
					     <div class="tta">
					     	 <div>
						        <label for="gt">Giới tính</label>
						        <select id="gt" name="gt" autocomplete="sex">
						        <%if(a.getGioiTinh()){ %>
						          <option value="Nam" selected>Nam</option>
						          <option value="Nữ">Nữ</option>
						          <%}else{ %>
						          <option value="Nam" >Nam</option>
						          <option value="Nữ" selected>Nữ</option>
						          <%} %>
						          
						        </select><br>
						    <%
						    	SimpleDateFormat dd = new SimpleDateFormat("yyyy-MM-dd");
						    	String ns = dd.format(a.getNgaySinh());
						    	String nm = "";
						    	if(a.getNgayMat()!= null){
						    	 nm = dd.format(a.getNgayMat());
						    	}
						    %>
						        <label for="ns">Ngày sinh</label>
						        <input type="date" id="ns" name="ns" value="<%=ns %>" ><br>
						      
						        <label for="dod">Ngày mất</label>
						        <input type="date" id="nm" name="nm" value="<%=nm %>" >
						       </div>
						      <div>
						        <label for="sdt">SDT</label>
						        <input type="text" id="sdt" name="sdt" value="<%=a.getSdt() %>" autocomplete="tel"><br>
						      
						        <label for="cccdBM">CCCDBM</label>
						        <input type="text" id="cccdbm" name="cccdbm" value="<%=a.getCccdBM() %>" autocomplete="off"><br>
						    
						        <label for="cccdVC">CCCDVC</label>
						        <input type="text" id="cccdvc" name="cccdvc" value="<%=a.getCccdVC()%>" autocomplete="off"><br>
						      </div>
					     </div>
					     <div class="ttb">
					        <label for="dc">Địa chỉ</label>
					        <input type="text" id="dc" name="dc" value="<%=a.getDiaChi() %>" autocomplete="street-address">
					      </div>
					      <div class="ttc">
					        <label for="gc">Ghi chú</label>
					        <textarea id="gc" name="gc" ><%=a.getGhiChu() %></textarea>
					      </div>
					    </div>
					  </div>
					</form>
				</div>
			</div>
		</div>
	</div>
</body>

</html>
