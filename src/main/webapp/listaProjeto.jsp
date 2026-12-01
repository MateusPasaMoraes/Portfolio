<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="tituloPagina" value="Projetos" scope="request" />
<jsp:include page="header.jsp" />

<div class="wrap pagina">
    <div class="pagina__topo">
        <div>
            <h1 class="pagina__titulo">Projetos cadastrados</h1>
            <p class="pagina__desc">Os trabalhos da turma, com link e tecnologias usadas.</p>
        </div>
        <a class="btn btn--primario" href="cadastroProjeto">Novo projeto</a>
    </div>

    <jsp:include page="mensagens.jsp" />

    <c:choose>
        <c:when test="${empty listarProjeto}">
            <div class="vazio">
                <h2>Nenhum projeto cadastrado</h2>
                <p>Cadastre o primeiro com título, descrição, link e tecnologias.</p>
                <a class="btn btn--primario" href="cadastroProjeto">Cadastrar projeto</a>
            </div>
        </c:when>
        <c:otherwise>
            <ul class="caixa projetos">
                <c:forEach var="projeto" items="${listarProjeto}">
                    <c:choose>
                        <c:when test="${fn:startsWith(projeto.link, 'http://') or fn:startsWith(projeto.link, 'https://')}">
                            <c:set var="destino" value="${projeto.link}" />
                        </c:when>
                        <c:otherwise>
                            <c:set var="destino" value="https://${projeto.link}" />
                        </c:otherwise>
                    </c:choose>

                    <li class="projeto">
                        <div>
                            <h2 class="projeto__titulo">${fn:escapeXml(projeto.titulo)}</h2>
                            <p class="projeto__desc">${fn:escapeXml(projeto.descricao)}</p>

                            <ul class="projeto__tecnologias" aria-label="Tecnologias">
                                <c:forEach var="tecnologia" items="${fn:split(projeto.tecnologias, ',')}">
                                    <c:if test="${not empty fn:trim(tecnologia)}">
                                        <li>${fn:escapeXml(fn:trim(tecnologia))}</li>
                                    </c:if>
                                </c:forEach>
                            </ul>

                            <div class="projeto__rodape">
                                <c:if test="${not empty projeto.link}">
                                    <a class="projeto__link" href="${fn:escapeXml(destino)}" target="_blank" rel="noopener noreferrer">${fn:escapeXml(projeto.link)}</a>
                                </c:if>
                                <c:if test="${not empty projeto.data_criacao}">
                                    <span>Criado em ${fn:escapeXml(projeto.data_criacao)}</span>
                                </c:if>
                            </div>
                        </div>

                        <div class="projeto__acoes">
                            <a class="btn btn--secundario btn--pequeno" href="selecaoProjeto?id=${projeto.id}">Editar</a>
                            <button class="btn btn--perigo-suave btn--pequeno" type="button" onclick="confirmDelete(${projeto.id})">Excluir</button>
                        </div>
                    </li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
</div>

<dialog class="dialogo" id="confirmDeleteModal" aria-labelledby="tituloExcluirProjeto">
    <h2 id="tituloExcluirProjeto">Excluir este projeto?</h2>
    <p>Essa ação não pode ser desfeita.</p>
    <div class="dialogo__acoes">
        <button class="btn btn--secundario" type="button" data-fechar>Cancelar</button>
        <a class="btn btn--perigo" id="confirmDeleteButton" href="#">Excluir</a>
    </div>
</dialog>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
