package com.dao;

import com.enums.Role;
import com.exceptions.InvalidCredentialsException;
import com.model.Instructor;
import com.model.Learner;

public interface AuthDao {

    Role login(String username, String password) throws InvalidCredentialsException;
    void signUp(Learner learner);

}
// if the method does not give you what u desire, just throw the exception