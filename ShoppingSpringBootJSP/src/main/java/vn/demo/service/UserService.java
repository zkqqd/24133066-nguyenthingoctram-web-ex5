package vn.demo.service;

import vn.demo.entity.User;

public interface UserService {
    void register(User user);
    User login(String username, String password);
}