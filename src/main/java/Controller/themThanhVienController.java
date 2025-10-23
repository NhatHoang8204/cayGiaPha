package Controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import Modal.thanhVienbo;
import bean.thanhVien;

/**
 * Servlet implementation class themThanhVienController
 */
@WebServlet("/themThanhVienController")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024 * 1,  // 1 MB
	    maxFileSize = 1024 * 1024 * 10,       // 10 MB
	    maxRequestSize = 1024 * 1024 * 15     // 15 MB
	)
public class themThanhVienController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public themThanhVienController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			
			SimpleDateFormat dd = new SimpleDateFormat("yyyy-MM-dd");
			
			RequestDispatcher rd = request.getRequestDispatcher("cayGiaPhaController");
			String im = request.getParameter("image");
	        String cccdMain = request.getParameter("cccd");
	        String ten = request.getParameter("ten")!=null?request.getParameter("ten"):null;
			String gtt = request.getParameter("gt")!=null?request.getParameter("gt"):null;
			Boolean gt = false;if(gtt.equals("nam") || gtt.trim().toUpperCase().equals("true")) {gt = true;}
			String sdt = request.getParameter("sdt")!=null?request.getParameter("sdt"):null;
			String nss = request.getParameter("ns");Date ns = nss!=""?dd.parse(nss):null;
			String nmm = request.getParameter("nm");Date nm = nmm!=""?dd.parse(nmm):null;
			String dc = request.getParameter("dc")!=null?request.getParameter("dc"):null;
			String gc = request.getParameter("gc")!=null?request.getParameter("gc"):null;
			
			thanhVien tvnew = new thanhVien(cccdMain, ten, gt, ns, im, nm, sdt, dc, gc, null, null, null, null);
			
			String cc = request.getParameter("cc");
			String d = request.getParameter("d");
			
			thanhVienbo tvb = new thanhVienbo();
			if(d!=null) {
				tvb.themVC(cc, tvnew);
				
			}
			else {
				tvb.themCon(cc, tvnew);
			}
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
