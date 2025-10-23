package Controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/dangkyController")
public class dangkyController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public dangkyController() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String nlpass = request.getParameter("nlpass");

        try {
            if (phone == null || phone.trim().isEmpty()
                    || password == null || password.trim().isEmpty()
                    || nlpass == null || nlpass.trim().isEmpty()) {
                request.setAttribute("thongbao", "Vui lòng nhập đầy đủ thông tin!");
                request.getRequestDispatcher("dangky.jsp").forward(request, response);
                return;
            }

            if (!password.equals(nlpass)) {
                request.setAttribute("thongbao", "Mật khẩu nhập lại không khớp!");
                request.getRequestDispatcher("dangky.jsp").forward(request, response);
                return;
            }

            // Chuyển sang trang đăng ký thành công
            request.setAttribute("sdt", phone);
            RequestDispatcher rd = request.getRequestDispatcher("dangkythanhcong.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("thongbao", "Có lỗi xảy ra, vui lòng thử lại!");
            request.getRequestDispatcher("dangky.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("dangky.jsp").forward(request, response);
    }
}