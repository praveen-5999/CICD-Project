<%@page import="java.sql.*"%>
<%
  if (request.getMethod().equals("POST")) {
    String email_id = request.getParameter("email_id");
    String password = request.getParameter("password");
    try
        {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","praveen","4189");
            String str = "select * from project where email_id=? and password=?";
           
            PreparedStatement st = con.prepareStatement(str);
            st.setString(1,email_id);
            st.setString(2,password);
            session.setAttribute("email_id",email_id); 
            ResultSet rs = st.executeQuery();
            if(rs.next())
            {
				Cookie ck=new Cookie("email_id",email_id);
				response.addCookie(ck);
                response.sendRedirect("praveen.html");
            }
            else{
                %>
                    <div style="padding: 10px; color: red;background-color: cornsilk; text-align: center;">
                        <%out.println("<h5>Mail or Password doesn't match!!</div><h5>");%>
                    </div>
                    <jsp:include page="log in.html"/>
                <%
                
            }

        }
        catch(Exception e)
        {
            out.println(e);
   }
}
%>