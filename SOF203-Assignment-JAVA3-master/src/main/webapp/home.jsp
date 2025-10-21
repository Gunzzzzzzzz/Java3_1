<%@ page isELIgnored="false" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<jsp:include page="/layout/header.jsp">
    <jsp:param name="activePage" value="home"/>
</jsp:include>

<main class="container-fluid">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/pages/home.css">

    <%-- ===== HERO SECTION - TIN NỔI BẬT NHẤT ===== --%>
    <c:if test="${not empty featuredNews}">
        <section class="hero-section">
            <div class="hero-image-container">
                <img src="${pageContext.request.contextPath}/${featuredNews.image}" alt="${featuredNews.title}">
                <div class="hero-overlay"></div>
            </div>
            <div class="hero-content">
                <span class="hero-category">${featuredNews.categoryId}</span>
                <h1 class="hero-title">
                    <a href="${pageContext.request.contextPath}/news-detail?id=${featuredNews.id}">${featuredNews.title}</a>
                </h1>
                <p class="hero-excerpt">${fn:substring(featuredNews.content, 0, 150)}...</p>
            </div>
        </section>
    </c:if>

    <%-- ===== MAIN GRID LAYOUT ===== --%>
    <div class="main-grid">
        <%-- COL 1: CÔNG NGHỆ --%>
        <section class="grid-column tech-column">
            <h2 class="section-title"><a href="${pageContext.request.contextPath}/category?id=ROBOT">Người máy & AI</a></h2>
            <div class="article-list">
                <c:forEach var="news" items="${techNews}">
                    <div class="article-card-small">
                        <a href="${pageContext.request.contextPath}/news-detail?id=${news.id}" class="article-image-small">
                            <img src="${pageContext.request.contextPath}/${news.image}" alt="${news.title}">
                        </a>
                        <div class="article-content-small">
                            <h3 class="article-title-small">
                                <a href="${pageContext.request.contextPath}/news-detail?id=${news.id}">${news.title}</a>
                            </h3>
                            <span class="article-date"><fmt:formatDate value="${news.postedDate}" pattern="dd-MM-yyyy"/></span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <%-- COL 2: THỂ THAO --%>
        <section class="grid-column sport-column">
            <h2 class="section-title"><a href="${pageContext.request.contextPath}/category?id=KHVT">Khám phá Vũ trụ</a></h2>
            <div class="article-list">
                <c:forEach var="news" items="${sportNews}">
                    <div class="article-card-small"><a href="${pageContext.request.contextPath}/news-detail?id=${news.id}" class="article-image-small">
                            <img src="${pageContext.request.contextPath}/${news.image}" alt="${news.title}">
                        </a>
                        <div class="article-content-small">
                            <h3 class="article-title-small">
                                <a href="${pageContext.request.contextPath}/news-detail?id=${news.id}">${news.title}</a>
                            </h3>
                            <span class="article-date"><fmt:formatDate value="${news.postedDate}" pattern="dd-MM-yyyy"/></span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <%-- COL 3: ĐỌC NHIỀU NHẤT --%>
        <aside class="sidebar-widget">
            <h3 class="widget-title">Top Viewed</h3>
            <ul class="most-viewed-list">
                <c:forEach var="news" items="${mostViewedNews}" varStatus="loop">
                    <li>
                        <a href="${pageContext.request.contextPath}/news-detail?id=${news.id}">
                            <span class="rank">${loop.count < 10 ? '0' : ''}${loop.count}</span>
                            <span class="title">${news.title}</span>
                        </a>
                    </li>
                </c:forEach>
            </ul>
        </aside>
    </div>
</main>

<jsp:include page="/layout/footer.jsp"/>