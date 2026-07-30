package Servlets;

import dao.AuditDao;
import dao.TransactionsDao;
import dao.UsersDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Status;
import model.Transactions;
import model.Type;
import model.Users;
import service.AuthService;

import java.io.IOException;

@WebServlet("/deposit")
public class DepositServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         try {

                    double amount = Double.parseDouble(request.getParameter("amount"));
                    HttpSession session = request.getSession();
                    Users user = (Users) session.getAttribute("user");
                    AuthService.deposit(amount, user.getId());
                    user = UsersDao.findByID(user.getId());
                    session.setAttribute("user", user);
                  Transactions transaction = new Transactions(user.getId(),Type.DEPOSIT,
                            amount,
                            user.getBalance(),
                            Status.SUCCESSFUL,
                            "Deposit"
                    );

                    TransactionsDao.create(transaction);
                    AuditDao.create( user.getEmail(),"Deposit","Amount Deposited");
                    request.setAttribute("success", "Amount Deposited Successfully");
                    RequestDispatcher rd = request.getRequestDispatcher("deposit.jsp");
                    rd.forward(request, response);

                } catch (Exception e) {

                    request.setAttribute("error",e.getMessage());

             RequestDispatcher rd = request.getRequestDispatcher("deposit.jsp");
             rd.forward(request, response);
                }

            }
        }

