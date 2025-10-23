package dao;

import bean.thanhVien;
import bean.conCai;

import java.text.ParseException;
import java.util.*;

public class DataGiaPha {
    private static thanhVien rootNode;

    public static thanhVien getRootNode() throws ParseException {
        if (rootNode == null) {
            buildTree();
        }
        return rootNode;
    }

    private static void buildTree() throws ParseException {
        List<thanhVien> thanhVienList = DataThanhVien.getThanhVienData();
        List<conCai> conCaiList = DataConCai.getConCaiData();

        
        // B1: Tạo map cccd -> thanhVien
        Map<String, thanhVien> thanhVienMap = new HashMap<>();
        for (thanhVien tv : thanhVienList) {
            thanhVienMap.put(tv.getCccd(), tv);
        }
        
        // B2: Map cha/mẹ -> danh sách con
        for (conCai cc : conCaiList) {
            thanhVien parent = thanhVienMap.get(cc.getCccd());
            thanhVien child = thanhVienMap.get(cc.getCccdCon());
            if (parent == null || child == null) continue;

            parent.addChild(child);
        }

        // B3: Thiết lập spouse (nếu có)
        for (thanhVien tv : thanhVienList) {
            if (tv.getCccdVC() != null) {
                thanhVien spouse = thanhVienMap.get(tv.getCccdVC());
                if (spouse != null && tv.getSpouse() == null) {
                    tv.setSpouse(spouse);
                    spouse.setSpouse(tv); // ràng buộc hai chiều
                }
            }
        }

        // B4: Tìm nút gốc — người không phải là con của ai
        Set<String> allChildrenIds = new HashSet<>();
        for (conCai cc : conCaiList) {
            allChildrenIds.add(cc.getCccdCon());
        }

        for (thanhVien tv : thanhVienList) {
            if (!allChildrenIds.contains(tv.getCccd())) {
                rootNode = tv;
                break;
            }
        }
    }
    
}
