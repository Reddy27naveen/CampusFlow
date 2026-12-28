
package com.student.dynamic;

import java.io.IOException;
import java.io.PrintWriter;

import com.pentagon.StudentDAO.StudentDAO;
import com.pentagon.StudentDAO.StudentDAOImp;
import com.pentagon.StudentDTO.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        StudentDAO st = new StudentDAOImp();

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            req.setAttribute("error", "Email and Password are required!");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
            return;
        }

        try {
            Student s = st.getStudent(email.trim(), password);

            if (s != null) {

                HttpSession session = req.getSession(true);

                session.setAttribute("student", s);
                session.setAttribute("success", "Logged in Successfully :)");

                resp.sendRedirect("dashboard.jsp");

            } else {

                req.setAttribute("error", "Failed To Log In :(");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }

        } catch (RuntimeException e) {

            req.setAttribute("error", "Something went wrong. Please try again.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);

            e.printStackTrace();
        }
    }
}
