<jsp:directive.page contentType="text/html; charset=UTF-8" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
	<title>Posts</title>
</head>

<body>
	<div class="d-flex flex-column min-vh-100 bg-light">
		<!-- Navbar -->
	    <nav class="navbar navbar-dark bg-dark">
	      <div class="container">
	        <span class="navbar-brand mb-0 h1">Facebook CRUD</span>
	        <a href="/facebook/logout" class="btn btn-warning">
		    	<i class="bi bi-door-closed"></i> Logout
		  	</a>
	      </div>
	    </nav>
		<div class="p-5">
			<h1>Lista de Posts</h1>
				
				<div class="mb-3">
					<a class="bi bi-house"
			           href="${pageContext.request.contextPath}/">Home</a>
				</div>
				
				
				    <div class="row g-4">
				
				        <c:forEach var="post" items="${posts}">
				            <div class="col-md-6 col-lg-4">
				
				                <div class="card h-100 shadow-sm border-0">
				                    <div class="card-body d-flex flex-column">

				                        <p class="card-text flex-grow-1">
				                            ${post.getContent()}
				                        </p>
				                       
				                        <fmt:formatDate 
				                            value="${post.getPostDate()}" 
				                            pattern="dd/MM/yyyy" 
				                            var="postDate" />
				
				                        <div class="mt-3 text-muted small">
				                            <i class="bi bi-calendar3"></i>
				                            <c:out value="${postDate}" />
				                        </div>
				
				                        <div class="mt-1 fw-semibold d-flex justify-content-beetwen">
				                            <div class="mx-2">
				                            <i class="bi bi-person"></i>
				                            ${post.getUser().getName()}
				                            </div>
				                       <div>
				                            <a class="bi bi-pencil-square" 
					      	   href="${pageContext.request.contextPath}/posts/update?post_id=${post.getId()}"></a>
					      	
					      	<a class="bi bi-trash"
					      	   href="${pageContext.request.contextPath}/posts/delete?post_id=${post.getId()}"></a>
					      
					      </div>
				                        </div>
				
				                    </div>
				                </div>
				
				            </div>
				        </c:forEach>
				<a href="/facebook/redirectpostform" 
				   class="btn btn-primary">
					Cadastrar Post
				</a>
				    </div>
		</div>
				
	   
	    <footer class="bg-dark text-white text-center py-3 mt-auto">
	      <div class="container">
	        <p class="mb-0">© 2025 Facebook CRUD. Todos os direitos reservados.</p>
	      </div>
	    </footer>
	</div>
	
	
	<script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.min.js"></script>
	<script type="text/javascript" src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>