package bean;

public class conCai {
    private String cccd;
    private String cccdCon;
    private int conThu;

    public conCai() {}

    public conCai(String cccd, String cccdCon, int conThu) {
        this.cccd = cccd;
        this.cccdCon = cccdCon;
        this.conThu = conThu;
    }

    public String getCccd() { return cccd; }
    public void setCccd(String cccd) { this.cccd = cccd; }

    public String getCccdCon() { return cccdCon; }
    public void setCccdCon(String cccdCon) { this.cccdCon = cccdCon; }

    public int getConThu() { return conThu; }
    public void setConThu(int conThu) { this.conThu = conThu; }
}
