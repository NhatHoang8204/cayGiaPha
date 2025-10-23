package Controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Modal.giaPhabo;
import Modal.suKienbo;
import Modal.taiKhoanbo;
import Modal.thanhVienbo;
import bean.suKien;

/**
 * Servlet implementation class suKienController
 */
@WebServlet("/suKienController")
public class suKienController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public suKienController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			HttpSession Session = request.getSession();
			RequestDispatcher rd = request.getRequestDispatcher("suKien.jsp");
			suKienbo skb = new suKienbo();
			thanhVienbo tvb = new thanhVienbo();
			giaPhabo gpb = new giaPhabo();
			taiKhoanbo tkb = new taiKhoanbo(); 
			
			ArrayList<suKien> ds = skb.getDSSK();
			int SlTv = tvb.getSoLuongThanhVien();
			int SlTh = gpb.getTongSoTheHe();
			int SlSk = skb.getSlSK();
			int SlTk = tkb.getSlTK();
			
			Session.setAttribute("dsSK", ds);
			Session.setAttribute("SlTv", SlTv);
			Session.setAttribute("SlTh", SlTh);
			Session.setAttribute("SlSk", SlSk);
			Session.setAttribute("SlTk", SlTk);
			
			rd.forward(request, response);
		} catch (Exception e) {
			e.printStackTrace();// TODO: handle exception
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
