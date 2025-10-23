package bean;

public class taiKhoan {
	private int ma;
	private String sdt;
	private String mk;
	private Boolean vaiTro;
	private Boolean trangThai;
	private Boolean quyen;
	public taiKhoan() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public taiKhoan(int ma, String sdt, String mk, Boolean vaiTro, Boolean trangThai, Boolean quyen) {
		super();
		this.ma = ma;
		this.sdt = sdt;
		this.mk = mk;
		this.vaiTro = vaiTro;
		this.trangThai = trangThai;
		this.quyen = quyen;
	}
	
	public Boolean getQuyen() {
		return quyen;
	}

	public void setQuyen(Boolean quyen) {
		this.quyen = quyen;
	}

	public int getMa() {
		return ma;
	}
	public void setMa(int ma) {
		this.ma = ma;
	}
	public String getSdt() {
		return sdt;
	}
	public void setSdt(String sdt) {
		this.sdt = sdt;
	}
	public String getMk() {
		return mk;
	}
	public void setMk(String mk) {
		this.mk = mk;
	}
	public Boolean getVaiTro() {
		return vaiTro;
	}
	public void setVaiTro(Boolean vaiTro) {
		this.vaiTro = vaiTro;
	}
	public Boolean getTrangThai() {
		return trangThai;
	}
	public void setTrangThai(Boolean trangThai) {
		this.trangThai = trangThai;
	}
	
	
}
