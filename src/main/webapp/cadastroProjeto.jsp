<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page = "header.jsp" />
<div class="container">
    <h1 class="pagina-titulo">Cadastro de Projetos</h1>
    <% if (session.getAttribute("successMessage") != null) { %> <div class="alert alert-success"> <%= session.getAttribute("successMessage") %> <% session.removeAttribute("successMessage"); %> </div> <% } %> <% if (session.getAttribute("errorMessage") != null) { %> <div class="alert alert-danger"> <%= session.getAttribute("errorMessage") %> <% session.removeAttribute("errorMessage"); %> </div> <% } %>
    <form class="form-card" action="cadastroProjeto" method="post">
        <div class="mb-3">
            <label class="form-label" for="titulo">Título</label>
            <input type="text" class="form-control" id="titulo" name="titulo" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label" for="descricao">Descrição</label>
            <textarea class="form-control" id="descricao" name="descricao" rows="3"></textarea>
        </div>
        
        <div class="mb-3">
            <label class="form-label" for="link">Link</label>
            <input class="form-control" id="link" name="link">
        </div>
        
         <div class="mb-3">
            <label class="form-label" for="tecnologias">Tecnologias</label>
            <input class="form-control" id="tecnologias" name="tecnologias">
        </div>
        
         <div class="mb-3">
            <label class="form-label" for="data">Data</label>
            <input class="form-control" id="data" name="data">
         </div>
        <button type="submit" class="btn btn-primary">Cadastrar</button>
        <a class="btn btn-secondary" href="listaProjeto">Cancelar</a>

    </form>
</div>
<jsp:include page = "footer.jsp" />
