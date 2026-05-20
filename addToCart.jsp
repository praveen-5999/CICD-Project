<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="javax.naming.*" %>

<%
// Get parameters from the form
String item_id = request.getParameter("itemId");
// Assuming you have a user ID stored in session, you can get it like this
String email_id = (String)session.getAttribute("email_id");
String item_name=request.getParameter("itemname");
String item_price=request.getParameter("itemprice");



try {

		String username="";
		Cookie[] cookies=request.getCookies();
		if(cookies!=null){
			for(Cookie cookie:cookies){
				if(cookie.getName().equals("email_id")){
					username=cookie.getValue();
					break;
				}
			}
		}
		oracle.jdbc.driver.OracleDriver d=new oracle.jdbc.driver.OracleDriver();
		DriverManager.registerDriver(d);
		Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","Akhil","Akhil");
			
    
    // Prepare SQL statement to insert into cart table
    String sql = "INSERT INTO cart (email_id, item_id,item_name,item_price) VALUES (?,?,?,?)";
    PreparedStatement pstmt = con.prepareStatement(sql);
    pstmt.setString(1, email_id);
    pstmt.setString(2, item_id);
	pstmt.setString(3, item_name);
	pstmt.setString(4, item_price);

    // Execute the statement
    pstmt.executeUpdate();
	out.print("Added to cart sucessfully <br>");
	out.print("email_id   item_id   item_name   item_price <br>");
	out.print(" "+email_id+" "+item_id+" "+item_name+" "+item_price);

    // Close the connections
    pstmt.close();
    con.close();

   
    
} catch (Exception e) {
    out.println("An error occurred: " + e.getMessage());
    e.printStackTrace();
}
%>
