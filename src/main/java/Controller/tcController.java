package Controller;

import java.io.IOException;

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

/**
 * Servlet implementation class tcController
 */
@WebServlet("/tcController")
public class tcController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public tcController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			thanhVienbo tvb = new thanhVienbo();
			giaPhabo gpb = new giaPhabo();
			suKienbo skb = new suKienbo();
			taiKhoanbo tkb = new taiKhoanbo(); 
			int SlTv = tvb.getSoLuongThanhVien();
			int SlTh = gpb.getTongSoTheHe();
			int SlSk = skb.getSlSK();
			int SlTk = tkb.getSlTK();
			HttpSession Session = request.getSession();
			String un = (String)Session.getAttribute("un");
			Session.setAttribute("SlTv", SlTv);
			Session.setAttribute("SlTh", SlTh);
			Session.setAttribute("SlSk", SlSk);
			Session.setAttribute("SlTk", SlTk);
			Session.setAttribute("un", un);
			RequestDispatcher rd = request.getRequestDispatcher("trangChu.jsp");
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
