<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>
<jsp:include page="header.jsp" />

<div class="container">
    <h1 class="pagina-titulo">Notícias e artigos</h1>
    <p>Publicações da comunidade.</p>
    <% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>
    
    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="alert alert-info">Ainda não existem publicações.</div>
    <% } %>
    
    <% if (postagens != null) { for (Postagem postagem : postagens) { %>
        <article class="postagem">
            <h2><c:out value="<%= postagem.getTitulo() %>" /></h2>
            
            <% if (postagem.getImagem() != null) { pageContext.setAttribute("imagemPostagem", postagem.getImagem()); %>
                <img class="mb-3" src="${fn:escapeXml(imagemPostagem)}" alt="Imagem da postagem">
            <% } %>
            
            <p class="conteudo"><c:out value="<%= postagem.getConteudo() %>" /></p>
            <small class="meta">Publicado por <strong><c:out value="<%= postagem.getAutorNome() %>" /></strong> em
                <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
            </small>
        </article>
    <% } } %>
</div>
<jsp:include page="footer.jsp" />
