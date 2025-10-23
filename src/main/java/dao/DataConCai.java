package dao;

import java.util.ArrayList;
import java.util.List;

import bean.conCai;

public class DataConCai {
    public static List<conCai> getConCaiData() {
        List<conCai> list = new ArrayList<>();

        // Người 001 có 2 con
        list.add(new conCai("001", "003", 1));
        list.add(new conCai("001", "004", 2));

        // Người 003 có 3 con
        list.add(new conCai("003", "005", 1));
        list.add(new conCai("003", "006", 2));
        list.add(new conCai("003", "007", 3));

        // Người 004 có 3 con
        list.add(new conCai("004", "008", 1));
        list.add(new conCai("004", "009", 2));
        list.add(new conCai("004", "010", 3));

        // Người 005 có 2 con
        list.add(new conCai("005", "011", 1));
        list.add(new conCai("005", "012", 2));

        // Người 006 có 3 con
        list.add(new conCai("006", "013", 1));
        list.add(new conCai("006", "014", 2));
        list.add(new conCai("006", "015", 3));

        // Người 007 có 3 con
        list.add(new conCai("007", "016", 1));
        list.add(new conCai("007", "017", 2));
        list.add(new conCai("007", "018", 3));

        // Người 008 có 1 con
        list.add(new conCai("008", "019", 1));

        // Người 009 có 1 con
        list.add(new conCai("009", "020", 1));
        
        list.add(new conCai("014", "026", 1));
        list.add(new conCai("014", "027", 1));
        list.add(new conCai("019", "029", 1));
        return list;
    }
}
