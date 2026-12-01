/* Confirmação de exclusão com <dialog> nativo (não depende de Bootstrap). */

function confirmDelete(id) {
    var dialogo = document.getElementById('confirmDeleteModal');
    var confirmar = document.getElementById('confirmDeleteButton');

    // Link que executa a exclusão do projeto
    confirmar.setAttribute('href', 'excluirProjeto?id=' + encodeURIComponent(id));
    dialogo.showModal();
}

function confirmDeletePostagem(id) {
    var dialogo = document.getElementById('confirmDeletePostagemModal');
    var formulario = document.getElementById('formExcluirPostagem' + id);
    var confirmar = document.getElementById('confirmDeletePostagemButton');

    confirmar.onclick = function () {
        formulario.submit();
    };
    dialogo.showModal();
}

document.addEventListener('click', function (e) {
    // Botões "Cancelar"
    var fechar = e.target.closest('[data-fechar]');
    if (fechar) {
        fechar.closest('dialog').close();
        return;
    }
    // Clique no fundo escurecido
    if (e.target.tagName === 'DIALOG') {
        e.target.close();
    }
});
