<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1 style="text-align:center;font-size:60px; color: purple; background: yellow">Welcome to JSP</h1>    
	                                                                   <%-- Tamaño de fuente, color de fuente y color de fondo --%>
	<h2 style="font-size:60px;">HTML Links</h2>
	<p>HTML links are defined with the a tag:</p>
	<a href="https://www.w3schools.com">This is a link</a>                                   <%-- como generar un hypervinculo --%>
	
	<h2>HTML Images</h2>
<p>HTML images are defined with the img tag:</p>
<img src="images/w3schools.jpg" alt="W3Schools.com" width="104" height="142">  <%-- Mostrar imagen desde la ruta(src) y con mensaje
                                                                                  de descripción en caso de fallo con (alt) --%>
<p>****** This is a <br> paragraph with a line break. *******</p>

                                  <pre>The 
                                       title                     <%--  la etiqueta (pre) permite dar espacios y saltos de linea --%>
                                       Attribute</pre>
<p title="I'm a tooltip">Esto es una frase que encierra una descripción.</p>     
                                                         <%-- Muestra una descripción cuando posicionas el mouse sobre la frase --%>
	<!-- Con estos simbolos se crea un comentario -->
	<!-- Para gregar codigo de java en el documento html, en un archivo JSP se utiliza el lenguaje de scripting 
	llamado scriptlet -->
	<%-- Este es un comentario de JSP --%>
	
<%-- Exercise:      Inside the editor, complete the following steps:
                    -   Set the background color of the <body> to powderblue
					-   Set the text color of the <h2> to blue
					-	Set the font-family of the <h2> to verdana
					-	Set the text-align of the <p> to center
					-	Set the font-size of the <p> to 20px --%>
<!-- Solution:  -->
<body style="background-color:powderblue">

<h2 style="color:blue; font-family:verdana">Welcome to My Page</h2>
<p style="text-align:center; font-size:20px">This is a styled paragraph.</p>

<%-- Exercise 2:		Wrap the word important in a <strong> element
						-	Wrap the word carefully in an <em> element
						-	Wrap the word milk in a <mark> element
						-	Wrap the 2 in H2O with a <sub> element
						-	Wrap the word blue in a <del> element --%>
<!-- Solution:  -->
<h2 style="color:red; font-size:100px">Formatting Text</h2>

<p>This is an <strong>important</strong> message.</p>
<p>Please read <em>carefully</em>.</p>
<p>Do not forget to buy <mark>milk</mark> today.</p>
<p>The chemical formula for water is: H<sub>2</sub>O</p>
<p>My favorite color is <del>blue</del> red.</p>

	<%--     El código de java se escribe entre los simbolos    <% y %>      --%>
	<%
	List<String> nombres = List.of("Juan", "Maria", "Pedro", "Ana");
	%>

	<ul>
		<%                                         
			for (String nombre : nombres) {
		%>
			<li><%=nombre%></li>
		<%
		}
		%>
	</ul>


</body>
</html>