package dao;

import java.util.ArrayList;

import bean.taiKhoan;

public class DataTaiKhoan {

    public static ArrayList<taiKhoan> getTaiKhoanData() {
    	ArrayList<taiKhoan> list = new ArrayList<>();

        // ⚠️ Demo dữ liệu mẫu — có thể thay bằng dữ liệu thật từ CSDL
        list.add(new taiKhoan(1, "0912345678", "123456", true,true, true));   // Quản trị viên
        list.add(new taiKhoan(2, "0987654321", "matkhau1", false,true, false)); // Thành viên
        list.add(new taiKhoan(3, "0909090909", "matkhau2", false,false , false)); // Bị khóa
        list.add(new taiKhoan(4, "0933333333", "abcd1234", false, true, false));
        list.add(new taiKhoan(5, "0977777777", "admin123", true, true, true));
        list.add(new taiKhoan(6, "0944444444", "qwerty", false, true, false));
        list.add(new taiKhoan(7, "0922222222", "zxcvbn", false, true, false));
        list.add(new taiKhoan(8, "0955555555", "password", false, false, false));
        list.add(new taiKhoan(9, "0966666666", "pass123", false, true, false));
        list.add(new taiKhoan(10, "0938888888", "hello123", true, true, true));

        return list;
    }
}
