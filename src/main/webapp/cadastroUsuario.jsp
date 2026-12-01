<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container">
    <h1 class="pagina-titulo">Criar usuário</h1>

    <c:if test="${not empty erro}">
        <div class="alert alert-danger">
            <c:out value="${erro}" />
        </div>
    </c:if>

    <form class="form-card" action="cadastroUsuario" method="post">
        <div class="mb-3">
            <label class="form-label" for="nome">Nome</label>
            <input class="form-control"
                   type="text"
                   id="nome"
                   name="nome"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label" for="email">E-mail</label>
            <input class="form-control"
                   type="email"
                   id="email"
                   name="email"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label" for="senha">Senha</label>
            <input class="form-control"
                   type="password"
                   id="senha"
                   name="senha"
                   minlength="6"
                   required>
        </div>

        <button class="btn btn-primary" type="submit">
            Cadastrar
        </button>

        <a class="btn btn-secondary" href="login">
            Voltar
        </a>
    </form>
</div>

<jsp:include page="footer.jsp" />
 