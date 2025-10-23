package Modal;

import java.text.ParseException;
import java.util.ArrayList;
import java.util.Date;

import bean.conCai;
import bean.thanhVien;
import dao.DataThanhVien;

public class thanhVienbo {

    public int getSoLuongThanhVien() throws ParseException {
        ArrayList<thanhVien> list = DataThanhVien.getThanhVienData();
        return list.size();
    }

    public static void main(String[] args) throws ParseException {
        thanhVienbo tvb = new thanhVienbo(); // tạo đối tượng
        int a = tvb.getSoLuongThanhVien();   // gọi phương thức
        System.out.println("Số lượng thành viên: " + a);
    }
    public void xoaTV(String cccd) {
    	//Duyệt ds thanhVien và xóa thành viên có cccd này, tv nào có ô cccdBM hoặc cccdVC thì với thí.cccd thì chuyển ô đó thành null
    	//duyệt ds conCai, nếu this.cccd trùng với conCai.cccd hoặc conCai.cccdCon thì xóa đối tượng conCai đó
    	//hiện tại chưa hoàn thiện kết nối csdl nên chưa thể làm dc. vì Data được thêm thủ công trước mỗi lần chạy
    	
    }
    public void suaTV(String cccd, String hoTen, Boolean gioiTinh, Date ngaySinh, String anh, Date ngayMat, String sdt,
			String diaChi, String ghiChu, String cccdBM, String cccdVC) {
    	xoaTV(cccd);
    	thanhVien a = new thanhVien(cccd, hoTen, gioiTinh, ngaySinh, anh, ngayMat, sdt, diaChi, ghiChu, cccdBM, cccdVC, null, null);
    	//thêm tv a vào CSDL bảng thanhVien, 
    	//thêm cccd và cccdBM vào bảng conCai(nếu cccdBM != null)
    	//duyệt ds thanhVien và thêm cccd vào cccdVC cho thanhVien có cccd = this.cccdVC
    	
    }
    public thanhVien getThanhVienByCCCD(String cccd) throws Exception{
        ArrayList<thanhVien> list = DataThanhVien.getThanhVienData();

        for (thanhVien tv : list) {
            if (tv.getCccd().equals(cccd)) {
                return tv; // tìm thấy người có CCCD trùng
            }
        }
        return null; // không tìm thấy
    }
    public void themVC(String cccd, thanhVien a) throws Exception{
    	thanhVien main = getThanhVienByCCCD(cccd);
    	main.setCccd(a.getCccd());
    	//them thanhVien a vào bảng thanhVien ở cơ sở dữ liệu
    	a.setCccdVC(cccd);
    	
    }
    
    public void themCon(String cccd, thanhVien a) throws Exception{
    	thanhVien main = getThanhVienByCCCD(cccd);
    	int i = main.getChildren().size() +1;
    	//them thanhVien a vào bảng thanhVien ở cơ sở dữ liệu
    	conCai cc = new conCai(cccd, a.getCccd(), i);
    	
    }
}
