package bean;

import java.util.Date;

public class suKien {
	private int maSK;
	private String ten;
	private String noiDung;
	private Date thoiGian;
	public suKien() {
		super();
		// TODO Auto-generated constructor stub
	}
	public suKien(int maSK, String ten, String noiDung, Date thoiGian) {
		super();
		this.maSK = maSK;
		this.ten = ten;
		this.noiDung = noiDung;
		this.thoiGian = thoiGian;
	}
	public int getMaSK() {
		return maSK;
	}
	public void setMaSK(int maSK) {
		this.maSK = maSK;
	}
	public String getTen() {
		return ten;
	}
	public void setTen(String ten) {
		this.ten = ten;
	}
	public String getNoiDung() {
		return noiDung;
	}
	public void setNoiDung(String noiDung) {
		this.noiDung = noiDung;
	}
	public Date getThoiGian() {
		return thoiGian;
	}
	public void setThoiGian(Date thoiGian) {
		this.thoiGian = thoiGian;
	}
	
	
}
