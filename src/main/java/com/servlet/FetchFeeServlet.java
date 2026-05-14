package com.servlet;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/FetchFeeServlet")
public class FetchFeeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        try {

            int sid = Integer.parseInt(
                    req.getParameter("studentID"));

            FeePayment f =
                    new FeePaymentDAO().getByStudentID(sid);

            if (f == null) {
                res.getWriter().println("Student Not Found");
                return;
            }

            req.setAttribute("data", f);

            req.getRequestDispatcher(
                    "feepaymentupdate.jsp")
                    .forward(req, res);

        } catch (Exception e) {
            res.getWriter().println(e.getMessage());
        }
    }
}