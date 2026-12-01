/* Menu do topo em telas pequenas. Sem JavaScript, o menu fica sempre visível. */
document.addEventListener('DOMContentLoaded', function () {
    var barra = document.querySelector('[data-topo]');
    var botao = document.querySelector('[data-menu]');
    if (!barra || !botao) return;

    function definir(aberto) {
        botao.setAttribute('aria-expanded', String(aberto));
        barra.setAttribute('data-aberto', String(aberto));
    }

    botao.addEventListener('click', function () {
        definir(botao.getAttribute('aria-expanded') !== 'true');
    });

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') definir(false);
    });
});
