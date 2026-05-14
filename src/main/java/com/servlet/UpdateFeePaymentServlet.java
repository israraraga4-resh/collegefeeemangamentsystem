package com.servlet;

import com.dao.FeePaymentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateFeePaymentServlet")
public class UpdateFeePaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        try {

            // DEBUGGING
            System.out.println(req.getParameter("paymentID"));
            System.out.println(req.getParameter("studentID"));
            System.out.println(req.getParameter("studentName"));
            System.out.println(req.getParameter("amount"));
            System.out.println(req.getParameter("status"));

            // GET VALUES
            String paymentStr =
                    req.getParameter("paymentID");

            String studentStr =
                    req.getParameter("studentID");

            String name =
                    req.getParameter("studentName");

            String amountStr =
                    req.getParameter("amount");

            String status =
                    req.getParameter("status");

            // VALIDATION
            if(paymentStr == null ||
               studentStr == null ||
               amountStr == null){

                res.getWriter().println(
                        "Form data missing");

                return;
            }

            int paymentID =
                    Integer.parseInt(paymentStr);

            int studentID =
                    Integer.parseInt(studentStr);

            double amount =
                    Double.parseDouble(amountStr);

            // UPDATE
            FeePaymentDAO dao =
                    new FeePaymentDAO();

            dao.update(paymentID,
                    name,
                    amount,
                    status);

            // STORE SESSION
            HttpSession session =
                    req.getSession();

            session.setAttribute(
                    "paymentID", paymentID);

            session.setAttribute(
                    "studentID", studentID);

            session.setAttribute(
                    "studentName", name);

            session.setAttribute(
                    "amount", amount);

            session.setAttribute(
                    "status", status);

            // REDIRECT
            res.sendRedirect(
                    "update_success.jsp");

        }

        catch (Exception e) {

            res.getWriter().println(
                    e.getMessage());
        }
    }
}