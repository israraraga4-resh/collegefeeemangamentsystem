package com.servlet;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddFeePaymentServlet")
public class AddFeePaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        try {

            // 🔹 GET FORM DATA
            int studentID =
                    Integer.parseInt(req.getParameter("studentID"));

            String studentName =
                    req.getParameter("studentName");

            String paymentDate =
                    req.getParameter("paymentDate");

            double amount =
                    Double.parseDouble(req.getParameter("amount"));

            String status =
                    req.getParameter("status");

            // 🔴 SERVER SIDE VALIDATION
            if(studentID <= 0){

                res.getWriter().println(
                        "<h3>Invalid Student ID</h3>");

                return;
            }

            if(studentName == null ||
                    studentName.trim().isEmpty()){

                res.getWriter().println(
                        "<h3>Student Name Required</h3>");

                return;
            }

            if(amount < 0){

                res.getWriter().println(
                        "<h3>Negative Amount Not Allowed</h3>");

                return;
            }

            // 🔹 CREATE OBJECT
            FeePayment f = new FeePayment(

                    0,
                    studentID,
                    studentName,
                    java.sql.Date.valueOf(paymentDate),
                    amount,
                    status
            );

            // 🔹 SAVE INTO DATABASE
            FeePaymentDAO dao = new FeePaymentDAO();

            dao.addFee(f);

            // 🔹 STORE DATA IN SESSION
            HttpSession session = req.getSession();

            session.setAttribute("studentID", studentID);
            session.setAttribute("studentName", studentName);
            session.setAttribute("paymentDate", paymentDate);
            session.setAttribute("amount", amount);
            session.setAttribute("status", status);

            // 🔹 REDIRECT TO SUCCESS PAGE
            res.sendRedirect("success.jsp");

        } catch (Exception e) {

            res.getWriter().println(
                    "<h3>Error : "
                            + e.getMessage()
                            + "</h3>");
        }
    }
}