
package in.kce.wad.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import in.kce.wad.model.MobileRecharge;
import in.kce.wad.util.DBUtil;

public class MobileRechargeDAO {

    public void insertRecharge(MobileRecharge r) {

        String sql = "INSERT INTO mobile_recharge "
                   + "(operator, amount, validity, data) "
                   + "VALUES (?, ?, ?, ?)";

        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, r.getOperator());
            ps.setDouble(2, r.getAmount());
            ps.setString(3, r.getValidity());
            ps.setString(4, r.getData());

            ps.executeUpdate();

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<MobileRecharge> getAllRecharges() {

        List<MobileRecharge> list = new ArrayList<>();

        String sql = "SELECT * FROM mobile_recharge";

        try {
            Connection con = DBUtil.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            while (rs.next()) {
                MobileRecharge r = new MobileRecharge();

                r.setId(rs.getInt("id"));
                r.setOperator(rs.getString("operator"));
                r.setAmount(rs.getDouble("amount"));
                r.setValidity(rs.getString("validity"));
                r.setData(rs.getString("data"));

                list.add(r);
            }

            rs.close();
            st.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}

