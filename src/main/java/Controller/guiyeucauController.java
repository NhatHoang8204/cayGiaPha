package Controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/guiyeucauController")
public class guiyeucauController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public guiyeucauController() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            String sdt = request.getParameter("sdt");
            if (sdt == null || sdt.trim().isEmpty()) {
                sdt = "000.000.0000";
            }

            request.setAttribute("sdt", sdt);

            RequestDispatcher rd = request.getRequestDispatcher("guiyeucauthanhcong.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("thongbao", "Có lỗi xảy ra khi gửi yêu cầu. Vui lòng thử lại!");
            request.getRequestDispatcher("dangkythanhcong.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}