<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Página não encontrada</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;700&family=Pixelify+Sans:wght@500;700&display=swap">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/estilos.css">
</head>
<body>
    <main class="container livre pagina-erro">
        <section class="janela" aria-labelledby="titulo-erro">
            <h1 class="janela-barra" id="titulo-erro">Erro 404</h1>
            <div class="janela-corpo">
                <div class="codigo" aria-hidden="true">404</div>
                <p>A página que você tentou acessar não foi encontrada.</p>
                <a class="btn btn-primary btn-lg mt-2" href="${pageContext.request.contextPath}/">Voltar ao início</a>
            </div>
        </section>
    </main>
</body>
</html>
