package Modal;

import java.text.ParseException;

import bean.thanhVien;
import dao.DataGiaPha;

public class giaPhabo {

    public int getSoTheHe(thanhVien node) {
        if (node == null) return 0;

        // ✅ Kiểm tra null trước khi gọi isEmpty()
        if (node.getChildren() == null || node.getChildren().isEmpty()) {
            return 1;
        }

        int max = 0;
        for (thanhVien con : node.getChildren()) {
            int depth = getSoTheHe(con);
            if (depth > max) max = depth;
        }

        return max + 1; // Cộng thêm thế hệ hiện tại
    }

    // 🧩 Tính tổng số thế hệ của toàn bộ cây
    public int getTongSoTheHe() throws ParseException {
        thanhVien root = DataGiaPha.getRootNode();
        return getSoTheHe(root);
    }
}
