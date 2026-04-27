<jsp:directive.page contentType="text/html; charset=UTF-8" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
	<title>Cadastro de Posts</title>
</head>
<body>

	<div class="container">
		<div class="row">
			<div class="col-md-3"></div>
			
			<div class="col-md-6">
				<form action="${pageContext.request.contextPath}/posts/save" 
					  method="GET">
					<h1>${post eq null ? "Cadastro" : "Atualização"} de Post</h1>
					
					<div class="mb-3">
						<a class="bi bi-person"
				           href="${pageContext.request.contextPath}/posts">Posts</a>
					</div>
					
					<input type="hidden" 
					       name="post_id"
					       value="${post.getId()}"> 
					
					<div class="mb-3">
						<label for="content_post" class="form-label">
							Conteudo
						</label>
						<input type="text" 
						       id="content_post"
						       name="content_post"
						       class="form-control"
						       placeholder="Nome"
						       value="${post.getContent()}">
					</div>
					
					<div class="mb-3">
						
						
						<div class="">
							
						</div>
						
						<div class="">
							<select name="user_id" class="form-select">
						
						        <c:forEach var="user" items="${usuarios}">
						            <option value="${user.id}"
						                ${post != null && user.id == post.user.id ? 'selected' : ''}>
						                ${user.name}
						            </option>
						        </c:forEach>
						
						    </select>

						</div>
					</div>
										
					<button type="submit" class="btn btn-primary">
						${post eq null ? "Cadastrar" : "Atualizar"}
					</button>
				</form>
			</div>
			
			<div class="col-md-3"></div>
		</div>	
	</div>
</body>
</html>