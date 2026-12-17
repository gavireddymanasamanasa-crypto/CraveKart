package com.tap.dao;
import com.tap.model.User;


import java.util.List;

public interface UserDAO {
int   addUser(User user);
	User getUser(int id);
	void updateUser(User user);
	void deleteUser(int id);
	List<User> getAllUser();
	 User getUserByEmail(String email);
	
	

}
