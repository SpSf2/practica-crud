<%@ page import="java.util.List" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>                                       <%-- Indica que la JSP usa Java y que el contenido devuelto será HTML 
                                          con codificación UTF-8. Sirve para que caracteres como tildes o eñes se interpreten bien. --%>

<%--Aquí estás metiendo datos en el objeto request.	Se lee así: guarda en la petición un dato llamado "titulo" con este valor  --%>
<%															
request.setAttribute("titulo", "Practica de JSP"); 
request.setAttribute("autor", "Alumno");
request.setAttribute("nombres", List.of("Juan", "Maria", "Pedro", "Ana"));
%>
						<%--  La idea importante es esta: Java prepara datos y luego la JSP los muestra. --%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Datos JSP</title>
</head>
<body>

<h1>Practica de datos en JSP</h1>

<h2>Ejercicio 1: atributos simples con EL</h2>
<p>Titulo: ${titulo}</p>   <%-- ${titulo} usa "EL" para leer el atributo titulo guardado antes en el request.
								Se lee como: “imprime el valor del atributo llamado titulo. igual para Autor --%>
<p>Autor: ${autor}</p>

<h2>Ejercicio 2: lista con scriptlet</h2>
	<%
List<String> nombresScriptlet = List.of("Juan", "Maria", "Pedro", "Ana");
%>
	<ul>                                           <%-- Empieza un bucle for-each de Java.
	                                               Se lee como: “por cada elemento de la lista nombresScriptlet,
	                                               guárdalo temporalmente en la variable nombre”. --%>
		<%                                              
		for (String nombre : nombresScriptlet) {
		%>
			<li><%=nombre%></li>   
		<%                             
		}
%>
	</ul>              <%--  Cierra la lista HTML. El navegador verá cuatro <li> generados dinámicamente. --%>

	<h2>Ejercicio 3: condición con if / else</h2>
	
	<% int edad = 22; %>

	<% if (edad >= 18) { %>
		<p>Eres mayor de edad.</p>
	
	<% } else { %>
		<p>Eres menor de edad.</p>
		
	<% 	}  %>
	
	<h2>Ejercicio 4: condición con String</h2>
		<%
		String usuario = "Juan";
		%>
		
		<% if ("Juan".equals(usuario)) { %>
		    <p>Bienvenido, Juan.</p>
		<% } else { %>
		    <p>Usuario diferente.</p>
		<% } %>
		
		<h2>Ejercicio 5: tamaño de la lista</h2>
			<%
				List<String> alumnos = List.of("Juan", "Maria");
				int cantidad = alumnos.size();
			%>

	<p>La cantidad de alumnos es: <%= cantidad %></p>
	
	<h2>Ejercicio 6: lista con índice</h2>
		<%
		List<String> materias = List.of("HTML", "CSS", "Java", "SQL");
		%>
		
		<ul>
			<%
			for (int i = 0; i < materias.size(); i++) {
			%>
			    <li><%= i %> - <%= materias.get(i) %></li>
			<%
			}
	%>
	</ul>
	
	<h2>Ejercicio 7: filtrar nombres con if</h2>
		<%
		List<String> personas = List.of("Juan", "Maria", "Pedro", "Ana", "Javier"); 
		%>
		
			<ul>		
			<%
			for (String persona : personas) {
			    if (persona.startsWith("J")) {
			%>
			        <li><%= persona %></li>
			<%
			    }                            
			}
		  %>
		</ul>    <%-- Para cada nombre en la lista personas, Si su nombre empieza por J: guardala temporalmente en persona.
		                    y luego imprime tipo lista a persona --%>
</body>
</html>