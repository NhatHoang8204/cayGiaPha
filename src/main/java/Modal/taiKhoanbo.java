package Modal;

import java.util.ArrayList;

import bean.taiKhoan;
import dao.DataTaiKhoan;

public class taiKhoanbo {
	public ArrayList<taiKhoan> getdsTK(){
		ArrayList<taiKhoan> ds = DataTaiKhoan.getTaiKhoanData();
		return ds;
	}
	public int getSlTK() {
		ArrayList<taiKhoan> list = DataTaiKhoan.getTaiKhoanData();
		return list.size();
	}
    
    
}
