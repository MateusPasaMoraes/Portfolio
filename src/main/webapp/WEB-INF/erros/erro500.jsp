<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Cabeçalho e rodapé entram automaticamente (jsp-property-group de /WEB-INF/* no web.xml). --%>
<div class="wrap erro">
    <h1 class="erro__titulo">Algo deu errado do nosso lado</h1>
    <p class="erro__texto">Não foi possível concluir o que você pediu. Tente de novo em instantes. Se o problema continuar, avise quem cuida do site.</p>
    <div class="acoes">
        <a class="btn btn--primario" href="${pageContext.request.contextPath}/">Voltar ao início</a>
    </div>
</div>
