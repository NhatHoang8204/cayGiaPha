package Controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class dangnhapController
 */
@WebServlet("/dangnhapController")
public class dangnhapController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public dangnhapController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String un = request.getParameter("name");
    	String mk = request.getParameter("pass");
    	RequestDispatcher rds = request.getRequestDispatcher("dangnhap.jsp");
    	RequestDispatcher rdd = request.getRequestDispatcher("tcController");
    	
    	if(un != null && mk != null){
    		if(!un.equals("") && !mk.equals("")){
    			HttpSession session = request.getSession();
    			session.setAttribute("un", un);
        		rdd.forward(request, response);
        	}
        	else{
        		request.setAttribute("tb", "dd");
        		rds.forward(request, response);
        	}
    	
    	}else rds.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
