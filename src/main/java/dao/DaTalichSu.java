package dao;

import java.util.ArrayList;

import bean.lichSu;

public class DaTalichSu {
	private static ArrayList<lichSu> dsls;
	public static ArrayList<lichSu> getDS() {
        if (dsls == null) {
            buildDS();
        }
        return dsls;
    }
	public static ArrayList<lichSu> buildDS() {
		ArrayList<lichSu> ds = new ArrayList<lichSu>();
		String tita ="Lịch sử dòng họ";
		String nda = "Năm 1232, nhà Lý suy vong, Trần Thủ Độ đã bắt con cháu của dòng họ Lý chuyển sang họ Nguyễn.\r\n"
				+ "                            Khi Hồ Quý Ly lật đổ nhà Trần, ông ta đã giết rất nhiều con cháu của dòng họ Trần. Vì thế\r\n"
				+ "                            đến khi nhà Hồ sụp đổ, con cháu của họ Hồ vì sợ trả thù nên tất cả đã đổi sang họ Nguyễn.\r\n"
				+ "\r\n"
				+ "                            Năm 1592, nhà Mạc suy tàn, con cháu của dòng họ Mạc cũng lại đổi họ sang Nguyễn. Khi triều\r\n"
				+ "                            đại nhà Nguyễn nắm quyền năm 1802, một số con cháu của họ Trịnh cũng vì sợ trả thù nên lần\r\n"
				+ "                            lượt đổi họ sang Nguyễn, số còn lại trốn lên Bắc sang Trung Quốc. Trong luật của triều đại\r\n"
				+ "                            nhà Nguyễn, những người mang họ Nguyễn được hưởng nhiều đặc lợi, được triều đình ban thưởng,\r\n"
				+ "                            và vì thế các tội nhân cũng theo đó đổi họ sang Nguyễn nhằm tránh bị bắt.";
		lichSu a = new lichSu(tita, nda);
		
		String titb ="Thành tích";
		String ndb = "- Nguyễn Bặc: Công thần khai quốc nhà Đinh\r\n"
				+ "                            - Nguyễn Hiền: Trạng nguyên trẻ nhất trong lịch sử Việt Nam\r\n"
				+ "                            - Nguyễn Trãi: Công thần khai quốc nhà Hậu Lê\r\n"
				+ "                            - Nguyễn Xí: Công thần khai quốc nhà Hậu Lê\r\n"
				+ "                            - Nguyễn Trực, Lưỡng quốc trạng nguyên\r\n"
				+ "                            - Nguyễn Nghiêu Tư, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Quang Bật, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Giản Thanh, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Đức Lượng, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Thiến, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Bỉnh Khiêm, Trạng nguyên Việt Nam\r\n"
				+ "                            - Nguyễn Quyện, danh tướng nhà Mạc\r\n"
				+ "                            - Nguyễn Hoàng, chúa Nguyễn đầu tiên\r\n"
				+ "                            - Nguyễn Kỳ, Trạng nguyên Việt Nam";
		lichSu b = new lichSu(titb, ndb);
		
		ds.add(a);
		ds.add(b);
		return ds;
	}
}
