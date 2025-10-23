package Controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.websocket.Session;

import Modal.thanhVienbo;
import bean.thanhVien;

/**
 * Servlet implementation class suaController
 */
@WebServlet("/suaController")
public class suaController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public suaController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			String d = request.getParameter("d");
			RequestDispatcher rd = request.getRequestDispatcher("cayGiaPha.jsp");
			thanhVienbo tvb = new thanhVienbo();
			String c = request.getParameter("c");
			thanhVien a = tvb.getThanhVienByCCCD(c);
			SimpleDateFormat dd = new SimpleDateFormat("yyyy-MM-dd");
			
			if(d!=null) {
				String ten = request.getParameter("ten")!=null?request.getParameter("ten"):a.getHoTen();
				
				String gtt = request.getParameter("gt")!=null?request.getParameter("gt"):a.getGioiTinh().toString();
				Boolean gt = false;
				if(gtt.equals("nam") || gtt.trim().toUpperCase().equals("true")) {gt = true;}
				String sdt = request.getParameter("sdt")!=null?request.getParameter("sdt"):a.getSdt();
				String nss = request.getParameter("ns");
				String nmm = request.getParameter("nm");
				
				Date ns = nss!=""?dd.parse(nss):a.getNgaySinh();
				Date nm = nmm!=""?dd.parse(nmm):a.getNgayMat();
				String dc = request.getParameter("dc")!=null?request.getParameter("dc"):a.getDiaChi();
				String gc = request.getParameter("gc")!=null?request.getParameter("gc"):a.getGhiChu();
				String cccdbm = request.getParameter("cccdbm")!=null?request.getParameter("cccdBM"):a.getCccdBM();
				String cccdvc = request.getParameter("cccdvc")!=null?request.getParameter("cccdvc"):a.getCccdVC();
				
				tvb.suaTV(a.getCccd(), ten, gt, ns, a.getAnh(), nm, sdt, dc, gc, cccdbm, cccdvc);
			}else {
				tvb.xoaTV(c);
			}
			rd.forward(request, response);
			
		} catch (Exception e) {
			e.printStackTrace();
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
