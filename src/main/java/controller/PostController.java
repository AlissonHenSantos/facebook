package controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Post;
import model.User;
import model.dao.DAOFactory;
import model.dao.PostDAO;
import model.dao.UserDAO;


@WebServlet(urlPatterns = {"/posts", "/posts/delete", "/posts/save", "/posts/update", "/redirectpostform"})
public class PostController extends HttpServlet{

	
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String action = req.getRequestURI();
		System.out.println(action);
		
		switch(action) {
		
		case "/facebook/redirectpostform" : {
			loadUsers(req);
			RequestDispatcher rd = req.getRequestDispatcher("/post/form_post.jsp");
			rd.forward(req, resp);
			break;
		}
		
		case "/facebook/posts" : {
			loadPosts(req);
			RequestDispatcher rd = req.getRequestDispatcher("/post/posts.jsp");
			rd.forward(req, resp);
			break;
		}
		
		case "/facebook/posts/save" : {
			String postIdStr = req.getParameter("post_id");
			
			if(postIdStr == null || postIdStr == "") {
				insertPost(req);
			} else {
				int postId = Integer.parseInt(postIdStr);
				System.out.println(postId);
				updatePost(req, postId);
			}
			resp.sendRedirect("/facebook/posts");
			break;
		}
		
		case "/facebook/posts/update": {
			loadPost(req);
			loadUsers(req);
			RequestDispatcher rd = 
					req.getRequestDispatcher("/post/form_post.jsp");	
			rd.forward(req, resp);
			break;
		}
		
		case "/facebook/posts/delete" : {
			deletePost(req);
			resp.sendRedirect("/facebook/posts");
			break;
		}
		}
		
	}
	
	private void loadPost(HttpServletRequest req) {
		String postIdStr = req.getParameter("post_id");
		int postId = Integer.parseInt(postIdStr);
		
		PostDAO postDAO = DAOFactory.createDAO(PostDAO.class);
		
		Post postToUpdate = null;
		try {
			postToUpdate = postDAO.findById(postId);
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		req.setAttribute("post", postToUpdate);
	}

	private void deletePost(HttpServletRequest req) {
		String postIdStr = req.getParameter("post_id");
		int postId = Integer.parseInt(postIdStr);
		
		Post post = new Post(postId);
		PostDAO postDAO = DAOFactory.createDAO(PostDAO.class);
		
		try {
			postDAO.delete(post);
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

	private void updatePost(HttpServletRequest req, int postId) {
		Post post = fillPost(req, postId);
		PostDAO postDAO = DAOFactory.createDAO(PostDAO.class);
		System.out.println(post);
		try {
			System.out.println(postDAO.update(post));
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

	private void insertPost(HttpServletRequest req) {
		Post post = fillPost(req, null);
		PostDAO postDAO = DAOFactory.createDAO(PostDAO.class);
		
		try {
			postDAO.save(post);
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	private void loadPosts(HttpServletRequest req) {
			PostDAO postDAO = DAOFactory.createDAO(PostDAO.class);
			
			List<Post> posts = List.of();
			
			try {
				posts = postDAO.listAll();
			} catch (Exception e) {
				e.printStackTrace();
			}
			req.setAttribute("posts", posts);
	}
	
	private void loadUsers(HttpServletRequest req) {
		UserDAO userDAO = DAOFactory.createDAO(UserDAO.class);
		
		List<User> users = List.of();
		
		try {
			users = userDAO.listAll();
		} catch (Exception e) {
			e.printStackTrace(); 
		}
		
		req.setAttribute("usuarios", users);
	}
	
	private Post fillPost(HttpServletRequest req, Integer postId) {
		String postContent = req.getParameter("content_post");
		System.out.println(req.getParameter("user_id"));
		Integer userIdPost = Integer.parseInt(req.getParameter("user_id"));
		Post post;
		
		if(postId == null) post = new Post();
		else post = new Post(postId);
		
		post.setContent(postContent);
		post.setUser(new User(userIdPost));
		
		return post;
	}
}
