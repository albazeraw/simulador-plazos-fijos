package servlets;

import java.io.IOException;
import java.util.ArrayList;

import entidad.Banco;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ServletCalcular
 */
@WebServlet("/ServletCalcular")
public class ServletCalcular extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletCalcular() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		if(request.getParameter("btnCalculo")!=null) {
			ArrayList<Banco> lbancos= new ArrayList<Banco>(); 
			Double TnaBp1 =Double.parseDouble(request.getParameter("txtTnaProv1"));
			Double TnaBp2=Double.parseDouble(request.getParameter("txtTnaProv2"));
			Double TnaBp3=Double.parseDouble(request.getParameter("txtTnaProv3"));
			Double TnaBna1 =Double.parseDouble(request.getParameter("txtTnaBna1"));
			Double TnaBna2=Double.parseDouble(request.getParameter("txtTnaBna2"));
			Double TnaBna3=Double.parseDouble(request.getParameter("txtTnaBna3"));
			Double TnaBh1 =Double.parseDouble(request.getParameter("txtTnaBh1"));
			Double TnaBh2=Double.parseDouble(request.getParameter("txtTnaBh2"));
			Double TnaBh3=Double.parseDouble(request.getParameter("txtTnaBh3"));
			Double monto=Double.parseDouble(request.getParameter("txtMonto"));
			Banco Prov=new Banco("Provincia",TnaBp1,TnaBp2,TnaBp3,monto);
			Banco BNA=new Banco("Nacion",TnaBna1,TnaBna2,TnaBna3,monto);
			Banco BH=new Banco("Hipotecario",TnaBh1,TnaBh2,TnaBh3,monto);
			lbancos.add(Prov);
			lbancos.add(BNA);
			lbancos.add(BH);
			request.setAttribute("lbancos",lbancos);
			request.getRequestDispatcher("AnalisisRendimientos.jsp").forward(request, response);
		
			

		}
		
	}

}
