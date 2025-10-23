package dao;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

import bean.thanhVien;

public class DataThanhVien {
	@SuppressWarnings("deprecation")
	public static ArrayList<thanhVien> getThanhVienData() throws ParseException {
		ArrayList<thanhVien> list = new ArrayList<>();
		
        // ⚠️ Demo: dữ liệu mẫu — bạn có thể chỉnh sửa thêm ảnh, ngày sinh, địa chỉ thực tế...
        list.add(new thanhVien("001", "Nguyễn Văn A", true, new SimpleDateFormat("yyyy-MM-dd").parse("1970-08-01"), "nam.jpg", null, "0901000001", "Hà Nội", "", null, "002", null, null));
        list.add(new thanhVien("002", "Nguyễn Thị B", false, new SimpleDateFormat("yyyy-MM-dd").parse("1973-09-02"), "nu.jpg", null, "0901000002", "Hà Nội"	, "", null, "001", null, null));
        list.add(new thanhVien("003", "Nguyễn Văn C", true, new SimpleDateFormat("yyyy-MM-dd").parse("1974-10-03"), "nam.jpg", null, "0901000003", "Hà Nội"	, "", "001", "021", null, null));
        list.add(new thanhVien("004", "Nguyễn Thị D", false, new SimpleDateFormat("yyyy-MM-dd").parse("1975-11-04"), "nu.jpg", null, "0901000004", "Hà Nội"	, "", "001", "022", null, null));
        list.add(new thanhVien("005", "Nguyễn Văn E", true, new SimpleDateFormat("yyyy-MM-dd").parse("1976-12-05"), "nam.jpg", null, "0901000005", "Hà Nội"	, "", "003", "023", null, null));
        list.add(new thanhVien("006", "Nguyễn Thị F", false, new SimpleDateFormat("yyyy-MM-dd").parse("1976-01-06"), "nu.jpg", null, "0901000006", "Hà Nội"	, "", "003", null, null, null));
        list.add(new thanhVien("007", "Nguyễn Văn G", true, new SimpleDateFormat("yyyy-MM-dd").parse("19976-02-07"), "nam.jpg", null, "0901000007", "Hà Nội"	, "", "003", "024", null, null));
        list.add(new thanhVien("008", "Nguyễn Thị H", false, new SimpleDateFormat("yyyy-MM-dd").parse("1976-03-08"), "nu.jpg", null, "0901000008", "Hà Nội"	, "", "004", null, null, null));
        list.add(new thanhVien("009", "Nguyễn Văn I", true, new SimpleDateFormat("yyyy-MM-dd").parse("1976-04-09"), "nam.jpg", null, "0901000009", "Hà Nội"	, "", "004", null, null, null));
        list.add(new thanhVien("010", "Nguyễn Văn K", true, new SimpleDateFormat("yyyy-MM-dd").parse("1977-05-10"), "nam.jpg", null, "0901000010", "Hà Nội"	, "", "004", null, null, null));
        list.add(new thanhVien("011", "Nguyễn Văn L", true, new SimpleDateFormat("yyyy-MM-dd").parse("1978-06-11"), "nam.jpg", null, "0901000011", "Hà Nội"	, "", "005", null, null, null));
        list.add(new thanhVien("012", "Nguyễn Thị M", false,new SimpleDateFormat("yyyy-MM-dd").parse("1978-07-12") , "nu.jpg", null, "0901000012", "Hà Nội"	, "", "005", null, null, null));
        list.add(new thanhVien("013", "Nguyễn Văn N", true, new SimpleDateFormat("yyyy-MM-dd").parse("1978-08-13"), "nam.jpg", null, "0901000013", "Hà Nội"	, "", "006", "033", null, null));
        list.add(new thanhVien("033", "Nguyễn Văn N", true, new SimpleDateFormat("yyyy-MM-dd").parse("1978-09-14"), "nam.jpg", null, "0901000013", "Hà Nội"	, "", "006", "013", null, null));
        list.add(new thanhVien("012", "Nguyễn Văn O", true, new SimpleDateFormat("yyyy-MM-dd").parse("1979-10-15"), "nam.jpg", null, "0901000014", "Hà Nội"	, "", "006", null, null, null));
        list.add(new thanhVien("015", "Nguyễn Văn P", true, new SimpleDateFormat("yyyy-MM-dd").parse("1970-11-16"), "nam.jpg", null, "0901000015", "Hà Nội"	, "", "006", null, null, null));
        list.add(new thanhVien("016", "Nguyễn Văn Q", true, new SimpleDateFormat("yyyy-MM-dd").parse("1980-12-17"), "nam.jpg", null, "0901000016", "Hà Nội"	, "", "007", null, null, null));
        list.add(new thanhVien("017", "Nguyễn Văn R", true, new SimpleDateFormat("yyyy-MM-dd").parse("1982-01-18"), "nam.jpg", null, "0901000017", "Hà Nội"	, "", "007", null, null, null));
        list.add(new thanhVien("018", "Nguyễn Thị S", false, new SimpleDateFormat("yyyy-MM-dd").parse("1982-02-19"), "nu.jpg", null, "0901000018", "Hà Nội"	, "", "007", null, null, null));
        list.add(new thanhVien("019", "Nguyễn Văn T", true, new SimpleDateFormat("yyyy-MM-dd").parse("1986-03-20"), "nam.jpg", null, "0901000019", "Hà Nội"	, "", "008", null, null, null));
        
        list.add(new thanhVien("021", "Nguyễn Văn U", false, new SimpleDateFormat("yyyy-MM-dd").parse("1988-04-21"), "nu.jpg", null, "0901000020", "Hà Nội"	, "", "", "003", null, null));
        list.add(new thanhVien("022", "Nguyễn Văn V", true, new SimpleDateFormat("yyyy-MM-dd").parse("1988-06-22"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", null, "004", null, null));
        list.add(new thanhVien("023", "Nguyễn Văn X", true, new SimpleDateFormat("yyyy-MM-dd").parse("1988-05-23"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "", "005", null, null));
        list.add(new thanhVien("024", "Nguyễn Văn Y", true, new SimpleDateFormat("yyyy-MM-dd").parse("1977-07-24"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "", "007", null, null));
        list.add(new thanhVien("025", "Nguyễn Văn W", true, new SimpleDateFormat("yyyy-MM-dd").parse("1989-08-25"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "", null, null, null));
        list.add(new thanhVien("026", "Nguyễn Văn Z", true, new SimpleDateFormat("yyyy-MM-dd").parse("1990-09-26"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "014", null, null, null));
        list.add(new thanhVien("027", "Nguyễn Văn XX", true, new SimpleDateFormat("yyyy-MM-dd").parse("1990-10-27"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "014", null, null, null));
        list.add(new thanhVien("029", "Nguyễn Văn YY", true, new SimpleDateFormat("yyyy-MM-dd").parse("1990-11-28"), "nam.jpg", null, "0901000020", "Hà Nội"	, "", "019", null, null, null));
        
		return list;
	}


}
