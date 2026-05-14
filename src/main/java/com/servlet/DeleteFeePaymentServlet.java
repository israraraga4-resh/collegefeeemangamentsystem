package com.servlet;

import com.dao.FeePaymentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/DeleteFeePaymentServlet")

public class DeleteFeePaymentServlet
extends HttpServlet {

protected void doPost(
HttpServletRequest req,
HttpServletResponse res)

throws ServletException, IOException {

try {

int studentID =
Integer.parseInt(
req.getParameter("studentID"));

FeePaymentDAO dao =
new FeePaymentDAO();

dao.deleteByStudentID(studentID);

res.sendRedirect(
"DisplayFeePaymentsServlet");

}
catch(Exception e){

res.getWriter().println(e);

}

}

}