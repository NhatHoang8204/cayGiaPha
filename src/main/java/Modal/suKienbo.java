package Modal;

import java.util.ArrayList;

import bean.suKien;
import dao.DataSuKien;

public class suKienbo {
	public ArrayList<suKien> getDSSK(){
		return DataSuKien.getSuKienData();
		
	}
	public int getSlSK() {
		ArrayList<suKien> ds = getDSSK();
		return ds.size();
	}
}
