<%@page import="javax.websocket.Session"%>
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
		    padding: 20px;
		    width: 100%;           /* chiếm hết chiều ngang */
		    height: 100%;         /* bạn có thể chỉnh cao phù hợp */
		    overflow: auto;        /* scroll cả ngang và dọc khi cần */
		    border: 1px solid #ccc;
		    position: relative;
		    overflow: hidden;
		    cursor: grab;
		    padding-bottom: 100px;
		 }
		 .noidung-r:active {
		    cursor: grabbing;
		}
		.tree { 
			display: inline-block;
			position: relative;
			min-width: auto;
			transform: scale(0.5);
    		transform-origin: top center; /* giữ gốc phía trên giữa */ 
		    right: 15%;
		}
		.tree ul {
		    padding-top: 20px;
		    position: relative;
		    display: flex;
		    justify-content: center;
		    overflow: visible;
		}
		.tree li {
		    list-style-type: none;
		    position: relative;
		    padding: 20px 5px 0 5px;
		    text-align: center;
		}
		.tree li ul::before { display: none; }
		.tree li::before, .tree li::after {
		    content: '';
		    position: absolute;
		    top: 0;
		    border-top: 3px solid #000000;
		    width: 50%;
		    height: 20px;
		}
		.tree li::before { right: 50%; }
		.tree li::after { left: 50%; }
		.tree li:only-child::before, .tree li:only-child::after { display: none; }
		.tree li:first-child::before { border: none; }
		.tree li:last-child::after { border: none; }
		
		.node {
		    background: white;
		    padding: 8px;
		    border-radius: 10px;
		    border: 2px solid #007bff;
		    display: inline-block;
		    width: 140px;
		    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
		    position: relative;
		}
		.node:hover { background: #007bff; color: white; }
		
		.node img {
		    width: 80px;
		    height: 80px;
		    border-radius: 5px;
		    object-fit: cover;
		    margin-bottom: 6px;
		}
		
		.node b {
		  	color: black; 
		}
		.node small {
		  	color: black;
		}
				
		
		.couple {
		    display: inline-flex;
		    align-items: center;
		    gap: 10px;
		    position: relative;
		}
		.couple::before {
		    content: '';
		    position: absolute;
		    top: 50%;
		    left: 50%;
		    width: 20px;
		    height: 3px;
		    background: #000000;
		    transform: translateX(-50%);
		}
		.couple::after {
		    content: '';
		    position: absolute;
		    top: -20px;
		    left: 70px;
		    border-top: 3px solid #000000;
		    border-left: 3px solid #000000;
		    width: 50%;
		    height: 18px;
		    background-color: #rgba(89, 87, 87, 0.189);
		}
		/* Ẩn đường nối của couple nếu li chứa nó là con cuối cùng */
		
		li:last-child > .couple::after,
		li:only-child > .couple::after {
		    display: none;
		}
		



		
		/* Nếu couple là con duy nhất */
		.child-couple ul li:only-child .couple::after,
		.child-couple ul li:only-child .couple::before {
		    display: none;
		}

		.node.main-parent::after {
		    content: '';
		    position: absolute;
		    left: 50%;
		    bottom: -25px;
		    border-left: 3px solid #000000;
		    height: 25px;
		    transform: translateX(-50%);
		}
		
		.node.main-parent::before {
		    content: '';
		    position: absolute;
		    left: 50%;
		    top: -20px;
		    border-left: 3px solid #000000;
		    height: 20px;
		    transform: translateX(-50%);
		}
		.couple .node.main-parent::after {
		    left: 0;
		    transform: none;
		    margin-left: 50%;
		}
		
		.child-couple { padding-right: 50px; }
		.ccc {
		    position: absolute; 
		    top: -5px;
		    width: 100%;
		    height: 61px;
		    background-color:  #rgba(89, 87, 87, 0.189);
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
					<div class="tree">
					
					<%!
					
					void renderTree(thanhVien m, JspWriter out) throws java.io.IOException {
					    out.println("<li>");
					    if (m != null) {
						    if (m.getSpouse() != null) {
						        out.println("<div class='couple'>");
						        out.println("<div class='node main-parent'>");
						        out.println("<a href='thongTinChiTietController?cccd=" + m.getCccd() + "'>");
						        out.println("<img src='" + m.getAnh() + "'>");
						        out.println("<div><b>" + m.getHoTen() + "</b></div>");
						        out.println("<div><small>" + m.getNamSinh() + "</small></div>");
						        out.println("</a>");
						        out.println("</div>");
						
						        thanhVien spouse = m.getSpouse();
						        out.println("<div class='node'>");
						        out.println("<a href='thongTinChiTietController?cccd=" + spouse.getCccd() + "'>");
						        out.println("<img src='" + spouse.getAnh() + "'>");
						        out.println("<div><b>" + spouse.getHoTen() + "</b></div>");
						        out.println("<div><small>" + spouse.getNamSinh() + "</small></div>");
						        out.println("</a>");
						        out.println("</div>");
						        out.println("</div>");
						
						        if (m.getChildren() != null) {
						            out.println("<div class='child-couple'><ul>");
						            List<thanhVien> ds = m.getChildren();
						            for (thanhVien child : ds) {
						                renderTree(child, out);
						            }
						            out.println("</ul></div>");
						        }
						    } else {
						        out.println("<div class='node main-parent'>");
						        out.println("<a href='thongTinChiTietController?cccd=" + m.getCccd() + "'>");
						        out.println("<img src='" + m.getAnh() + "'>");
						        out.println("<div><b>" + m.getHoTen() + "</b></div>");
						        out.println("<div><small>" + m.getNamSinh() + "</small></div>");
						        out.println("</a>");
						        out.println("</div>");
						        if (m.getChildren() != null) {
						            out.println("<ul>");
						            for (thanhVien child : m.getChildren()) {
						                renderTree(child, out);
						            }
						            out.println("</ul>");
						        }
						    }
						    out.println("</li>");
						}
					}
					%>
					
					<%
					    thanhVien root = (thanhVien)Session.getAttribute("rootNode");
					    out.println("<ul>");
					    renderTree(root, out);
					    out.println("</ul>");
					%>
				<div class="ccc"></div>
				</div>
			</div>
		</div>
	</div>
</body>
<script>
const container = document.querySelector('.noidung-r');

let isDown = false;
let startX, startY;
let scrollLeft, scrollTop;

container.addEventListener('mousedown', (e) => {
    isDown = true;
    container.classList.add('active');
    startX = e.pageX - container.offsetLeft;
    startY = e.pageY - container.offsetTop;
    scrollLeft = container.scrollLeft;
    scrollTop = container.scrollTop;
});

container.addEventListener('mouseleave', () => {
    isDown = false;
    container.classList.remove('active');
});

container.addEventListener('mouseup', () => {
    isDown = false;
    container.classList.remove('active');
});

container.addEventListener('mousemove', (e) => {
    if(!isDown) return;
    e.preventDefault();
    const x = e.pageX - container.offsetLeft;
    const y = e.pageY - container.offsetTop;
    const walkX = (x - startX); // chiều ngang
    const walkY = (y - startY); // chiều dọc
    container.scrollLeft = scrollLeft - walkX;
    container.scrollTop = scrollTop - walkY;
});
</script>

</html>
