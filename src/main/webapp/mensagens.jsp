<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- Avisos de sucesso e erro. Lê successMessage e errorMessage da sessão (e remove após exibir) e "erro" da requisição. --%>
<c:if test="${not empty sessionScope.successMessage}">
    <div class="aviso aviso--ok" role="status">
        <svg width="18" height="18" viewBox="0 0 20 20" fill="none" aria-hidden="true"><circle cx="10" cy="10" r="9" fill="#0d5820"/><path d="M5.8 10.4l2.6 2.6 5.2-5.6" stroke="#fff" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
        <p>${fn:escapeXml(sessionScope.successMessage)}</p>
    </div>
    <c:remove var="successMessage" scope="session" />
</c:if>
<c:if test="${not empty sessionScope.errorMessage}">
    <div class="aviso aviso--erro" role="alert">
        <svg width="18" height="18" viewBox="0 0 20 20" fill="none" aria-hidden="true"><circle cx="10" cy="10" r="9" fill="#b3261e"/><path d="M10 5.5v5.8M10 14.2v.1" stroke="#fff" stroke-width="2" stroke-linecap="round"/></svg>
        <p>${fn:escapeXml(sessionScope.errorMessage)}</p>
    </div>
    <c:remove var="errorMessage" scope="session" />
</c:if>
<c:if test="${not empty requestScope.erro}">
    <div class="aviso aviso--erro" role="alert">
        <svg width="18" height="18" viewBox="0 0 20 20" fill="none" aria-hidden="true"><circle cx="10" cy="10" r="9" fill="#b3261e"/><path d="M10 5.5v5.8M10 14.2v.1" stroke="#fff" stroke-width="2" stroke-linecap="round"/></svg>
        <p>${fn:escapeXml(requestScope.erro)}</p>
    </div>
</c:if>
