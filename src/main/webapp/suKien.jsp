<%@page import="java.text.SimpleDateFormat"%>
<%@page import="bean.suKien"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Sự kiện</title>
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
            height: 100%;
            display: flex;
            justify-content: center;
        }
        
        .nd {
            display: flex;
            padding-top: 20px;
            width: 80%;
            gap: 5px;
        }
        .sukien{
        	width: 60%;
        	border-radius: 5px;
        	height: 100%;
        }
        .sukien-title{
        	display: flex;
        	justify-content: space-between;
        	background-color: #a9a79a;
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
		    background: #a9a79a;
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
		  .calend{
        	height: 100%;
        	width: 40%;
        }
		  .calendar {
		    background: white;
		    border-radius: 10px;
		    box-shadow: 0 2px 10px rgba(0,0,0,0.2);
		    display: inline-block;
		    width: 100%;
		    height: 100%;
		    
		  }
		
		  .calendar-header {
		    background: #a9a79a;
		    color: white;
		    padding: 10px;
		    border-radius: 8px 8px 0 0;
		    font-size: 18px;
		    font-weight: bold;
		    display: flex;
		    align-items: center;
		    justify-content: space-between;
		  }
		
		  .calendar-header button {
		    background: none;
		    border: none;
		    color: white;
		    font-size: 18px;
		    cursor: pointer;
		    transition: 0.2s;
		  }
		
		  .calendar-header button:hover {
		    color: #d2e3fc;
		  }
		
		  select {
		    border: none;
		    border-radius: 4px;
		    padding: 3px;
		    font-size: 14px;
		    margin: 0 2px;
		  }
		
		  .calend table {
		    border-collapse: collapse;
		    width: 100%;
		    margin-top: 5px;
		  }
		
		  .calend th {
		    background: #f6f7f9;
		    color: #333;
		    padding: 8px;
		  }
		
		  .calend td {
		    width: 50px;
		    height: 67px;
		    text-align: center;
		    cursor: pointer;
		    border-radius: 50%;
		    transition: all 0.2s ease;
		  }
		
		  .calend td:hover {
		    background: #e3f2fd;
		  }
		
		  .calend td.today {
		    background: #a9a79a;
		    color: white;
		    font-weight: bold;
		  }
		
		  td.selected {
		    background: #a9a79a;
		    color: white;
		    font-weight: bold;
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
                    <li><a href="cayGiaPhaController">Cây gia phả</a></li>
                    <li><a href="suKienController" class="active">Sự kiện</a></li>
                    <li><a href="taiKhoanController">tài khoản</a></li>
                </nav>
            </div>
            <div class="noidung-r">     
                <div class="nd">
                    <div class=sukien>
                    	<div class="sukien-title">
                    		<h2>Sự kiện dòng họ</h2>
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
						          <th>maSK</th><th>Sự kiện</th><th>Thời gian</th><th>Chi tiết</th>
						        </tr>
						      </thead>
						      <tbody>
						        <% 
						        SimpleDateFormat dd = new SimpleDateFormat("dd/mm/yyyy");
						          ArrayList<suKien> ds = (ArrayList<suKien>) Session.getAttribute("dsSK");
						          if(ds != null){
						            for(suKien s : ds){	
						        %>
						        <tr>
						          <td><%=s.getMaSK() %></td>
						          <td><%=s.getTen()%></td>
						          <td><%=dd.format(s.getThoiGian())%></td>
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
                    <div class="calend">	
						<div class="calendar">
						  <div class="calendar-header">
						    <button id="prevMonth">&#9664;</button>
						    <div>
						      <select id="monthSelect"></select>
						      <select id="yearSelect"></select>
						    </div>
						    <button id="nextMonth">&#9654;</button>
						  </div>
						
						  <table id="calendarTable">
						    <thead>
						      <tr>
						        <th>CN</th><th>T2</th><th>T3</th><th>T4</th><th>T5</th><th>T6</th><th>T7</th>
						      </tr>
						    </thead>
						    <tbody></tbody>
						  </table>
						</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
   <script>
  const today = new Date();
  let currentMonth = today.getMonth();
  let currentYear = today.getFullYear();
  let selectedDate = today;

  const monthSelect = document.getElementById("monthSelect");
  const yearSelect = document.getElementById("yearSelect");
  const calendarBody = document.querySelector("#calendarTable tbody");

  const months = [
    "Tháng 1", "Tháng 2", "Tháng 3", "Tháng 4",
    "Tháng 5", "Tháng 6", "Tháng 7", "Tháng 8",
    "Tháng 9", "Tháng 10", "Tháng 11", "Tháng 12"
  ];

  // Khởi tạo danh sách tháng và năm
  for (let i = 0; i < 12; i++) {
    const opt = document.createElement("option");
    opt.value = i;
    opt.textContent = months[i];
    monthSelect.appendChild(opt);
  }

  const yearNow = today.getFullYear();
  for (let y = yearNow - 50; y <= yearNow + 50; y++) {
    const opt = document.createElement("option");
    opt.value = y;
    opt.textContent = y;
    yearSelect.appendChild(opt);
  }

  function generateCalendar(month, year) {
    calendarBody.innerHTML = "";
    monthSelect.value = month;
    yearSelect.value = year;

    const firstDay = new Date(year, month, 1).getDay();
    const daysInMonth = new Date(year, month + 1, 0).getDate();
    let date = 1;

    for (let i = 0; i < 6; i++) {
      const row = document.createElement("tr");
      for (let j = 0; j < 7; j++) {
        const cell = document.createElement("td");
        if (i === 0 && j < firstDay) {
          cell.textContent = "";
        } else if (date > daysInMonth) {
          break;
        } else {
          cell.textContent = date;

          if (
            date === today.getDate() &&
            month === today.getMonth() &&
            year === today.getFullYear()
          ) {
            cell.classList.add("today");
          }

          cell.addEventListener("click", () => {
        	  // Xóa highlight cũ (selected + today)
        	  document.querySelectorAll("td.selected, td.today").forEach(td => td.classList.remove("selected", "today"));

        	  // Đánh dấu ô được chọn
        	  cell.classList.add("selected");
        	  selectedDate = new Date(year, month, date);

        	  console.log("Ngày được chọn:", selectedDate.toLocaleDateString("vi-VN"));
        	});


          date++;
        }
        row.appendChild(cell);
      }
      calendarBody.appendChild(row);
    }
  }

  // Nút chuyển tháng
  document.getElementById("prevMonth").addEventListener("click", () => {
    currentMonth--;
    if (currentMonth < 0) {
      currentMonth = 11;
      currentYear--;
    }
    generateCalendar(currentMonth, currentYear);
  });

  document.getElementById("nextMonth").addEventListener("click", () => {
    currentMonth++;
    if (currentMonth > 11) {
      currentMonth = 0;
      currentYear++;
    }
    generateCalendar(currentMonth, currentYear);
  });

  // Khi chọn tháng/năm
  monthSelect.addEventListener("change", () => {
    currentMonth = parseInt(monthSelect.value);
    generateCalendar(currentMonth, currentYear);
  });

  yearSelect.addEventListener("change", () => {
    currentYear = parseInt(yearSelect.value);
    generateCalendar(currentMonth, currentYear);
  });

  // Khởi tạo lịch ban đầu
  generateCalendar(currentMonth, currentYear);
</script>
</body>
</html>