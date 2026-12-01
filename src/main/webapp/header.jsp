<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="uri" value="${pageContext.request.requestURI}" />
<c:set var="logado" value="${not empty sessionScope.usuarioLogado}" />
<!doctype html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title><c:if test="${not empty tituloPagina}">${fn:escapeXml(tituloPagina)} – </c:if>Portfólio IFC Videira</title>
        <meta name="description" content="Projetos, notícias e artigos da turma de Informática do IFC Campus Videira.">
        <meta name="theme-color" content="#0d5820">
        <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='7' fill='%230d5820'/%3E%3Cpath d='M11 6v20' stroke='%23e5534b' stroke-width='1.6'/%3E%3Cpath d='M15 11h10M15 16h10M15 21h7' stroke='%23fff' stroke-width='2' stroke-linecap='round'/%3E%3C/svg%3E">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Literata:wght@400;600;700&family=Public+Sans:wght@400;500;600;700&display=swap">
        <link rel="stylesheet" href="${ctx}/assets/css/estilos.css">
        <script>document.documentElement.classList.add('js');</script>
        <script src="${ctx}/assets/js/site.js" defer></script>
    </head>
    <body>
        <a class="pular" href="#conteudo">Ir para o conteúdo</a>

        <header class="topo">
            <div class="wrap topo__barra" data-topo>
                <a class="marca" href="${ctx}/index" aria-label="Portfólio IFC Videira, página inicial">
                    <svg class="marca__icone" width="34" height="34" viewBox="0 0 32 32" aria-hidden="true">
                        <rect width="32" height="32" rx="7" fill="#0d5820"/>
                        <path d="M11 6v20" stroke="#e5534b" stroke-width="1.6"/>
                        <path d="M15 11h10M15 16h10M15 21h7" stroke="#fff" stroke-width="2" stroke-linecap="round"/>
                    </svg>
                    <span class="marca__texto">
                        <span class="marca__nome">Portfólio</span>
                        <span class="marca__sub">Informática, IFC Videira</span>
                    </span>
                </a>

                <button class="topo__menu" type="button" aria-expanded="false" aria-controls="menu-principal" data-menu>
                    <span></span>
                    <span class="somente-leitor">Abrir menu</span>
                </button>

                <nav class="nav" id="menu-principal" aria-label="Principal">
                    <c:if test="${not logado}">
                        <a class="nav__link" href="${ctx}/index"
                           <c:if test="${fn:endsWith(uri, '/index.jsp') or fn:endsWith(uri, '/')}">aria-current="page"</c:if>>Início</a>
                        <a class="nav__link" href="${ctx}/home"
                           <c:if test="${fn:endsWith(uri, '/home.jsp')}">aria-current="page"</c:if>>Sobre</a>
                        <a class="nav__link" href="${ctx}/contatos"
                           <c:if test="${fn:endsWith(uri, '/contatos.jsp')}">aria-current="page"</c:if>>Contatos</a>
                    </c:if>
                    <a class="nav__link" href="${ctx}/postagens"
                       <c:if test="${fn:endsWith(uri, '/postagens.jsp')}">aria-current="page"</c:if>>Notícias e artigos</a>
                    <c:if test="${logado}">
                        <a class="nav__link" href="${ctx}/listaProjeto"
                           <c:if test="${fn:contains(uri, 'Projeto')}">aria-current="page"</c:if>>Projetos</a>
                        <a class="nav__link" href="${ctx}/minhasPostagens"
                           <c:if test="${fn:contains(uri, 'Postagem')}">aria-current="page"</c:if>>Minhas postagens</a>
                    </c:if>
                </nav>

                <div class="conta">
                    <c:choose>
                        <c:when test="${logado}">
                            <span class="avatar" title="${fn:escapeXml(sessionScope.usuarioLogado.nome)}" aria-hidden="true">${fn:escapeXml(fn:toUpperCase(fn:substring(sessionScope.usuarioLogado.nome, 0, 1)))}</span>
                            <a class="btn btn--secundario btn--pequeno" href="${ctx}/logout">Sair</a>
                        </c:when>
                        <c:otherwise>
                            <a class="btn btn--primario btn--pequeno" href="${ctx}/login">Entrar</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </header>

        <main class="conteudo" id="conteudo">
