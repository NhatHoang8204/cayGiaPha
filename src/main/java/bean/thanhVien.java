package bean;

import java.util.Date;
import java.util.List;
import java.util.ArrayList;
import java.util.Calendar;


public class thanhVien {
	private String cccd;
	private String hoTen;
	private Boolean gioiTinh;
	private Date ngaySinh;
	private String anh;
	private Date ngayMat;
	private String sdt;
	private String diaChi;
	private String ghiChu;
	private String cccdBM;
	private String cccdVC;
	
	private thanhVien spouse;             // tham chiếu tới người vợ/chồng (nếu có)
    private List<thanhVien> children = new ArrayList<>();     // danh sách con cái
	public thanhVien() {
		super();
		// TODO Auto-generated constructor stub
	}
	public thanhVien(String cccd, String hoTen, Boolean gioiTinh, Date ngaySinh, String anh, Date ngayMat, String sdt,
			String diaChi, String ghiChu, String cccdBM, String cccdVC, thanhVien spouse, List<thanhVien> children) {
		super();
		this.cccd = cccd;
		this.hoTen = hoTen;
		this.gioiTinh = gioiTinh;
		this.ngaySinh = ngaySinh;
		this.anh = anh;
		this.ngayMat = ngayMat;
		this.sdt = sdt;
		this.diaChi = diaChi;
		this.ghiChu = ghiChu;
		this.cccdBM = cccdBM;
		this.cccdVC = cccdVC;
		this.spouse = spouse;
		this.children = children;
	}
	public String getCccd() {
		return cccd;
	}
	public void setCccd(String cccd) {
		this.cccd = cccd;
	}
	public String getHoTen() {
		return hoTen;
	}
	public void setHoTen(String hoTen) {
		this.hoTen = hoTen;
	}
	public Boolean getGioiTinh() {
		return gioiTinh;
	}
	public void setGioiTinh(Boolean gioiTinh) {
		this.gioiTinh = gioiTinh;
	}
	public Date getNgaySinh() {
		return ngaySinh;
	}
	public void setNgaySinh(Date ngaySinh) {
		this.ngaySinh = ngaySinh;
	}
	public String getAnh() {
		return anh;
	}
	public void setAnh(String anh) {
		this.anh = anh;
	}
	public Date getNgayMat() {
		return ngayMat;
	}
	public void setNgayMat(Date ngayMat) {
		this.ngayMat = ngayMat;
	}
	public String getSdt() {
		return sdt;
	}
	public void setSdt(String sdt) {
		this.sdt = sdt;
	}
	public String getDiaChi() {
		return diaChi;
	}
	public void setDiaChi(String diaChi) {
		this.diaChi = diaChi;
	}
	public String getGhiChu() {
		return ghiChu;
	}
	public void setGhiChu(String ghiChu) {
		this.ghiChu = ghiChu;
	}
	public String getCccdBM() {
		return cccdBM;
	}
	public void setCccdBM(String cccdBM) {
		this.cccdBM = cccdBM;
	}
	public String getCccdVC() {
		return cccdVC;
	}
	public void setCccdVC(String cccdVC) {
		this.cccdVC = cccdVC;
	}
	public thanhVien getSpouse() {
		return spouse;
	}
	public void setSpouse(thanhVien spouse) {
		this.spouse = spouse;
	}
	public List<thanhVien> getChildren() {
		return children;
	}
	public void setChildren(List<thanhVien> children) {
		this.children = children;
	}
	public void addChild(thanhVien child) {
        if (this.children == null) {
            this.children = new ArrayList<>();
        }
        this.children.add(child);
    }
	public int getNamSinh() {
		Calendar cal = Calendar.getInstance();
		cal.setTime(ngaySinh);
		int year = cal.get(Calendar.YEAR);
		return year;
	}
    
}
