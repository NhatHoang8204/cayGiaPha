package Controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import bean.thanhVien;
import dao.DataThanhVien;

@WebServlet("/thongTinChiTietController")
public class thongTinChiTietController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public thongTinChiTietController() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		try {
			String cccd = request.getParameter("cccd");

			ArrayList<thanhVien> list = DataThanhVien.getThanhVienData();
			thanhVien tv = null;
			for (thanhVien t : list) {
				if (t.getCccd().equals(cccd)) {
					tv = t;
					break;
				}
			}

			if (tv != null) {
				request.setAttribute("tv", tv);
				RequestDispatcher rd = request.getRequestDispatcher("thongTinChiTiet.jsp");
				rd.forward(request, response);
			} else {
				response.sendRedirect("cayGiaPha.jsp?error=notfound");
			}
		} catch (Exception e) {
			e.printStackTrace();// TODO: handle exception
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
