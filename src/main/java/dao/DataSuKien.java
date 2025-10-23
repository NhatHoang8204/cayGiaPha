package dao;

import java.util.*;
import bean.suKien;

public class DataSuKien {
    
    public static ArrayList<suKien> getSuKienData() {
    	ArrayList<suKien> dsSuKien = new ArrayList<>();
        
        Calendar cal = Calendar.getInstance();

        cal.set(1880, Calendar.MARCH, 5);
        dsSuKien.add(new suKien(1, "Thành lập dòng họ Cao Đình", 
                "Ngày tổ tiên Cao Đình khai sinh chi họ đầu tiên tại Nghệ An.", 
                cal.getTime()));

        cal.set(1910, Calendar.JANUARY, 20);
        dsSuKien.add(new suKien(2, "Mở rộng chi họ", 
                "Con cháu đời thứ 2 lập thêm nhánh họ tại Thanh Hóa.", 
                cal.getTime()));

        cal.set(1954, Calendar.MAY, 7);
        dsSuKien.add(new suKien(3, "Tham gia kháng chiến", 
                "Nhiều thành viên dòng họ tham gia kháng chiến chống Pháp, đóng góp cho đất nước.", 
                cal.getTime()));

        cal.set(1989, Calendar.APRIL, 30);
        dsSuKien.add(new suKien(4, "Xây dựng nhà thờ họ", 
                "Dòng họ cùng nhau đóng góp xây dựng nhà thờ tổ tiên tại quê hương.", 
                cal.getTime()));

        cal.set(2000, Calendar.SEPTEMBER, 2);
        dsSuKien.add(new suKien(5, "Tổ chức lễ giỗ tổ quy mô lớn", 
                "Lễ giỗ tổ được tổ chức long trọng, quy tụ gần 300 con cháu các chi họ.", 
                cal.getTime()));

        cal.set(2020, Calendar.JULY, 19);
        dsSuKien.add(new suKien(6, "Thành lập quỹ khuyến học dòng họ", 
                "Dòng họ lập quỹ khuyến học để hỗ trợ con cháu hiếu học, đạt thành tích tốt.", 
                cal.getTime()));

        return dsSuKien;
    }
}
